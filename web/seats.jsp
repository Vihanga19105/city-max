<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ticket Reservation</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .seat {
            width: 50px;
            height: 50px;
            border: 1px solid #ccc;
            display: flex;
            justify-content: center;
            align-items: center;
            margin: 5px;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
        }
        .seat:hover {
            background-color: #e2e6ea;
        }
        .seat.available {
            background-color: #198754;
            color: white;
        }
        .seat.booked {
            background-color: #dc3545;
            color: white;
            cursor: not-allowed;
        }
    </style>
</head>
<body>
    <div class="container my-4">
        <h1 class="text-center">Ticket Reservation</h1>
        <div class="row justify-content-center mt-4">
            <div class="col-md-8 text-center">
                <div id="seats-container" class="d-flex flex-wrap justify-content-center">
                    <!-- Seats will be loaded dynamically here -->
                </div>
                <div class="mt-4">
                    <p>Tickets Selected: <span id="selected-count">0</span></p>
                    <p>Total Price: $<span id="total-price">0</span></p>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0-alpha3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script>
        const seatsContainer = document.getElementById('seats-container');
        const selectedCountElement = document.getElementById('selected-count');
        const totalPriceElement = document.getElementById('total-price');
        const seatPrice = 10;
        let selectedSeats = 0;

        // Function to load seats
        function loadSeats(showId) {
            $.ajax({
                url: './SeatServlet',
                type: 'GET',
                data: { show_id: showId },
                dataType: 'json',
                contentType: "application/json;charset=utf-8",
                success: function (data) {
                    console.log(data);
                    seatsContainer.innerHTML = ''; // Clear previous seats
                    data.forEach(seat => {
                        const seatDiv = document.createElement('div');
                        seatDiv.classList.add('seat');
                        seatDiv.textContent = seat.seat_number;

                        if (seat.status === 'available') {
                            seatDiv.classList.add('available');
                            seatDiv.addEventListener('click', () => {
                                seatDiv.classList.toggle('selected');

                                if (seatDiv.classList.contains('selected')) {
                                    selectedSeats++;
                                } else {
                                    selectedSeats--;
                                }

                                selectedCountElement.textContent = selectedSeats;
                                totalPriceElement.textContent = selectedSeats * seatPrice;
                            });
                        } else {
                            seatDiv.classList.add('booked');
                        }

                        seatsContainer.appendChild(seatDiv);
                    });
                },
                error: function (xhr, status, error) {
                    console.error("Failed to load seats: " + error);
                }
            });
        }

        loadSeats(5);
    </script>
</body>
</html>
