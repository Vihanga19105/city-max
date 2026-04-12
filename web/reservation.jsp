<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Online Reservation</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.3/css/bootstrap.min.css" integrity="sha512-jnSuA4Ss2PkkikSOLtYs8BlYIeeIK1h99ty4YfvRPAlzr377vr3CXDb7sb7eEEBYjDtcYj+AjBH3FLv5uSJuXg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://js.stripe.com/v3/"></script>
    <style>
        body {
            background: linear-gradient(rgba(0, 0, 0, 0.9),rgba(0, 0, 0, 0.9),rgba(0, 0, 0),rgba(0, 0, 0)), url(asset/images/marvel-movie-bg.jpg) no-repeat center fixed;
            background-size: cover;
        }
        .error { color: red; }
        .success { color: green; }
        .loading { display: none; text-align: center; }
        .seat-box {
            width: 40px;
            height: 40px;
            line-height: 40px;
            text-align: center;
            border: 1px solid #ddd;
            border-radius: 5px;
            cursor: pointer;
            user-select: none;
            font-weight: bold;
            display: inline-block;
        }

        .seat-box.available {
            background-color: #28a745; 
            color: white;
            cursor: pointer;
        }

        .seat-box.booked {
            background-color: #dc3545;
            color: white;
            cursor: not-allowed;
            opacity: 0.7;
        }

        .seat-box.selected {
            background-color: #ffc107; 
            color: black;
            border: 2px solid #000;
        }

        #seat-container {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            justify-content: flex-start;
        }
    </style>
    
    <script type="text/javascript">
    $(document).ready(function () {
        loadMovies();
    let selectedSeats = []; 
    const ADULT_PRICE = 15;
    const CHILD_PRICE = 10;

    // Handle the reservation form submission
    $('#ReserveServlet').submit(function (event) {
        event.preventDefault();

        const movie = $('#movie').val();
        const show = $('#show').val();
        const userName = $('#userName').val();
        
        if (!movie || !show || selectedSeats.length === 0 || !userName) {
            alert("Please select all required fields including at least one seat!");
            return;
        }

        const totalTickets = parseInt($('#adultCount').val()) + parseInt($('#childCount').val());
        if (totalTickets !== selectedSeats.length) {
            alert("Please make sure the number of adult and child tickets matches the number of selected seats!");
            return;
        }

        // Calculate total price
        const totalAmount = (parseInt($('#adultCount').val()) * ADULT_PRICE + 
                           parseInt($('#childCount').val()) * CHILD_PRICE) * 100; // Convert to cents for Stripe

        // Send reservation data
        $.ajax({
            url: 'PaymentServlet',
            type: 'POST',
            data: {
                movie: movie,
                show: show,
                seat: selectedSeats.join(','),
                userName: userName,
                amount: totalAmount 
            },
            success: function (paymentResponse) {
                const stripe = Stripe('pk_test_51QVPvXFwgCXNjBwb7rWUSh0qwdpxquCVRySjcncBIuWKlcM9CnrH4milYJKbmtHesjiDTmhpPaunaG8IwNPhxBhv008Ylw6Xmx');
                stripe.redirectToCheckout({ sessionId: paymentResponse.sessionId })
                    .then(function (result) {
                        if (result.error) {
                            alert(result.error.message);
                        }
                    });
            },
            error: function (xhr, status, error) {
                alert("Error creating Stripe session: " + error);
            }
        });
    });


        // Load movie details from the URL parameters
        function loadMovies() {
            const urlParams = new URLSearchParams(window.location.search);
            const movieIdFromUrl = urlParams.get('movieId');
            const movieNameFromUrl = urlParams.get('movieName');

            if (movieIdFromUrl && movieNameFromUrl) {
                $('#movie').val(movieNameFromUrl);
                loadShows(movieIdFromUrl); 
            } else {
                console.error("Movie details not found in the URL.");
            }
        }

        // Load shows based on the selected movieId
        function loadShows(movieId) {
            $.ajax({
                url: 'ShowsListServlet',
                type: 'GET',
                data: { movie_id: movieId },
                dataType: 'json',
                success: function (shows) {
                    populateDropdown('#show', shows, 'show_time', 'show_id', 'Select Show');
                },
                error: function (xhr, status, error) {
                    showError('Error fetching shows: ' + error);
                    console.error(xhr.responseText);
                }
            });
        }

        // Load seats based on the selected showId
        $('#show').change(function () {
            const showId = $(this).val();
            if (showId) {
                loadSeats(showId);
            } else {
                clearDropdown('#seat');
            }
        });


// Load seats function
    function loadSeats(showId) {
        $.ajax({
            url: 'SeatsListServlet',
            type: 'GET',
            data: { show_id: showId },
            dataType: 'json',
            success: function (seats) {
                var $seatContainer = $('#seat-container');
                $seatContainer.empty();

                seats.forEach(function (seat) {
                    var seatBox = $('<div>')
                        .addClass('seat-box')
                        .text(seat.seat_number)
                        .data('seat-id', seat.seat_id)
                        .data('seat-number', seat.seat_number);

                    if (seat.is_available === true) {
                        seatBox.addClass('available').on('click', function () {
                            const seatId = $(this).data('seat-id');
                            const seatNumber = $(this).data('seat-number');
                            
                            if ($(this).hasClass('selected')) {
                                // Remove seat from selection
                                $(this).removeClass('selected');
                                selectedSeats = selectedSeats.filter(id => id !== seatId);
                            } else {
                                // Add seat to selection
                                $(this).addClass('selected');
                                selectedSeats.push(seatId);
                            }
                            
                            updateSelectedSeatsInfo();
                        });
                    } else {
                        seatBox.addClass('booked');
                    }

                    $seatContainer.append(seatBox);
                });
            },
            error: function (xhr, status, error) {
                showError('Error fetching seats: ' + error);
                console.error(xhr.responseText);
            }
        });
    }


    // Function to update selected seats information
    function updateSelectedSeatsInfo() {
        const count = selectedSeats.length;
        $('#selectedSeatsCount').text(count);
        
        if (count === 0) {
            $('#selectedSeatsList').text('No seats selected');
        } else {
            const seatNumbers = $('.seat-box.selected')
                .map(function() {
                    return $(this).data('seat-number');
                })
                .get()
                .join(', ');
            $('#selectedSeatsList').text('Selected seats: ' + seatNumbers);
        }

        // Reset ticket counts if they exceed selected seats
        if (parseInt($('#adultCount').val()) + parseInt($('#childCount').val()) > count) {
            $('#adultCount').val('0');
            $('#childCount').val('0');
        }

        updateTotalPrice();
    }

    // Function to increment ticket count
    window.incrementCount = function(id) {
        const currentVal = parseInt($('#' + id).val());
        const totalSelected = selectedSeats.length;
        const otherCount = id === 'adultCount' 
            ? parseInt($('#childCount').val()) 
            : parseInt($('#adultCount').val());

        if (currentVal + otherCount < totalSelected) {
            $('#' + id).val(currentVal + 1);
            updateTotalPrice();
        }
    }

    // Function to decrement ticket count
    window.decrementCount = function(id) {
        const currentVal = parseInt($('#' + id).val());
        if (currentVal > 0) {
            $('#' + id).val(currentVal - 1);
            updateTotalPrice();
        }
    }

    // Function to update total price
    function updateTotalPrice() {
        const adultCount = parseInt($('#adultCount').val());
        const childCount = parseInt($('#childCount').val());
        const totalPrice = (adultCount * ADULT_PRICE) + (childCount * CHILD_PRICE);
        $('#totalPrice').text('$' + totalPrice);
        console.log("Total" + totalPrice);
    }




        // Populate dropdown with options
        function populateDropdown(selector, items, textKey, valueKey, defaultOption) {
            var dropdown = $(selector);
            dropdown.empty();
            dropdown.append(new Option(defaultOption, ''));
            $.each(items, function (index, item) {
                dropdown.append(new Option(item[textKey], item[valueKey]));
            });
        }
    });
</script>

</head>
<body class="">
        <input type="hidden" id="seatId" name="seatId">
        <jsp:include page="partials/userNavbar.jsp" />
    <div class="d-flex flex-column align-items-center justify-content-between" style="margin-top: 50px">
    <form id="ReserveServlet" method="POST" class="mt-5 p-5 rounded shadow-lg w-75 mx-auto" style="background: rgb(63 63 63 / 50%);">
        <div class="w-100">
                <input type="text" id="movie" name="movie" readonly class="form-control bg-secondary text-white fw-bold text-center cursor-not-allowed bg-transparent border-0 fs-3" />
            </div>
        <h2 class="fs-6 font-semibold text-center text-white mb-4">- CITY MAX One Galle Face Mall - CITY MAX Colombo City Center -</h2>

        <!-- Movie Selection -->
        <div class="d-flex align-items-center w-100 gap-4">
            

            <!-- Show Selection -->
            <div class="mb-4 w-100">
                <label for="show" class="form-label text-white">Select Show:</label>
                <select id="show" name="show" class="form-select bg-secondary text-white">
                    <option value="">Select a show</option>
                    <!-- Options will be added dynamically -->
                </select>
            </div>         
        </div>
        

        <!-- Seat Selection -->
        <div class="mb-4">
            <label class="form-label text-white">Seats:</label>
            <div class="bg-secondary rounded-2 d-flex flex-column px-4">
                <h4 class="mt-4 text-center fw-bold">Pick a Seats</h4>
                <div class="w-100 mt-4 text-center px-2 rounded-4" style="background-color: #ddd">Screen</div>
                <div id="seat-container" class="d-flex flex-wrap justify-content-center gap-2 py-4 bg-secondary rounded">
                    <!-- All seat boxes will be dynamically added here -->
                </div>
                        <div class="mt-3 text-white d-flex align-items-center justify-content-around w-100 ">
                            <div class="d-flex align-items-center gap-2">
                                <div class="seat-box available"></div>
                                <span>Available Seats</span>
                            </div>
                            <div class="d-flex align-items-center gap-2">
                                <div class="seat-box booked"></div>
                                <span>Booked Seats</span>
                            </div>
                            <div class="d-flex align-items-center gap-2">
                                <div class="seat-box" style="background-color: #ffc107"></div>
                                <span>Selected Seats</span>
                            </div>
                        </div>
                <div class="p-4 rounded mt-4 text-white">
                    <div class="selected-seats-info mb-3">
                        <h5>Total Selected Seats: <span id="selectedSeatsCount">0</span></h5>
                        <p id="selectedSeatsList" class="mb-2">No seats selected</p>
                    </div>

                    <div class="row g-3">
                        <div class="col-md-6">
                            <label for="adultCount" class="form-label">Adults ($15)</label>
                            <div class="input-group">
                                <button type="button" class="btn btn-secondary bg-dark" onclick="decrementCount('adultCount')">-</button>
                                <input type="number" class="form-control text-center" id="adultCount" value="0" min="0" readonly>
                                <button type="button" class="btn btn-secondary bg-dark" onclick="incrementCount('adultCount')">+</button>
                            </div>
                        </div>

                        <div class="col-md-6">
                            <label for="childCount" class="form-label">Children ($10)</label>
                            <div class="input-group">
                                <button type="button" class="btn btn-secondary bg-dark" onclick="decrementCount('childCount')">-</button>
                                <input type="number" class="form-control text-center" id="childCount" value="0" min="0" readonly>
                                <button type="button" class="btn btn-secondary bg-dark" onclick="incrementCount('childCount')">+</button>
                            </div>
                        </div>
                    </div>

                    <div class="mt-4 text-center">
                        <h5>Total Amount: <span id="totalPrice">$0</span>&nbsp(VAT Included)</h5>
                    </div>
                </div>
                <input type="hidden" id="seat" name="seat">
                
            </div>
            
        </div>




        <!-- Username Input -->
        <div class="mb-4">
            <label for="userName" class="form-label text-white">Your UserID:</label>
            <input type="text" id="userName" name="userName" placeholder="Enter your name" required class="form-control bg-secondary text-white" />
        </div>

        <!-- Reserve Button -->
        <button type="submit" class="btn btn-primary bg-danger w-100 py-2">Reserve</button>
    </form>
</div>



  
</body>
</html>
