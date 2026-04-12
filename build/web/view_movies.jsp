<%
    String role = (String) session.getAttribute("role");
    String username = (String) session.getAttribute("username");

    if (role == null || !"admin".equals(role)) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<html>
<head>
    <title>View Movies</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.3/css/bootstrap.min.css" integrity="sha512-jnSuA4Ss2PkkikSOLtYs8BlYIeeIK1h99ty4YfvRPAlzr377vr3CXDb7sb7eEEBYjDtcYj+AjBH3FLv5uSJuXg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <link rel="stylesheet" href="https://cdn.datatables.net/1.13.5/css/jquery.dataTables.min.css">
    <script src="https://cdn.datatables.net/1.13.5/js/jquery.dataTables.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>


    <!-- Custom Styles -->
    <style>
        body {
            background: linear-gradient(rgba(0, 0, 0, 0.9),rgba(0, 0, 0, 0.9),rgba(0, 0, 0),rgba(0, 0, 0)), url(asset/images/marvel-movie-bg.jpg) no-repeat center;
            background-size: cover;
        }
        table.dataTable {
            width: 100%;
            border-collapse: collapse;
            font-family: Arial, sans-serif;
            color: #fff;
        }
        table.dataTable th, table.dataTable td {
            padding: 10px;
            text-align: center;
            border: 1px solid #ddd;
        }
        table.dataTable thead th {
            background-color: #232323;
            color: white;
        }
        table.dataTable tbody tr:hover {
            background-color: #0c0c0c;
        }

        /* Basic Modal Styling */
        .modal {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            display: none;
            align-items: center;
            justify-content: center;
        }

        .modal-content {
            background: #fff;
            padding: 20px;
            border-radius: 5px;
            max-width: 500px;
            margin: 0 auto;
        }

        .modal-footer {
            text-align: right;
            margin-top: 10px;
        }

        .modal-close {
            background: #333;
            color: #fff;
            padding: 5px 15px;
            border: none;
            cursor: pointer;
        }

        .modal-close:hover {
            background: #555;
        }

        .close-btn {
            color: white;
            background-color: red;
            border: none;
            padding: 8px 12px;
            cursor: pointer;
            border-radius: 4px;
            float: right;
        }
        .open-modal-btn {
            padding: 10px 20px;
            background-color: blue;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        
        div.dt-container .dt-length, div.dt-container .dt-search, div.dt-container .dt-info, div.dt-container .dt-processing, div.dt-container .dt-paging {
            font-size: 12px !important;
        }

            div.dt-container .dt-search input {
                padding: 8px !important;
            }

            div.dt-container .dt-paging .dt-paging-button:hover {
                border: none !important;
                background: #147d78 !important;
            }

        body.rtl div.dt-container div.dt-layout-cell.dt-start {
            text-align: right;
        }

        body.rtl div.dt-container div.dt-layout-cell.dt-end {
            text-align: left;
            float: left;
        }

        th, td {
            padding: 5px;
            font-size: 12px;
            align-content: center !important;
            align-items: center !important;
        }
        .dataTables_wrapper .dataTables_filter {
            float: right;
            text-align: right;
            margin-bottom: 10px;
        }
    </style>
</head>
<body>
    <jsp:include page="partials/navbar.jsp" />
    
    <div class="container text-white" style="margin-top: 80px">
        <div class="d-flex align-items-center justify-content-between">
            <h2 class="mb-5 fw-bold">Movies List</h2>
            <button id="addMovie" class="border-0 rounded-5 text-white fw-medium bg-danger px-3 py-2 mb-4">Add Movie</button>
        </div>
        
        <table id="moviesTable">
            <thead>
                <tr>
                    <th>Movie Name</th>
                    <th>Genre</th>
                    <th>Description</th>
                    <th>Duration</th>
                    <th>Tags</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
            </tbody>
        </table>
    </div>


    <div class="modal" id="myModal">
        <div class="modal-content">
            <div class="d-flex align-items-center justify-content-between">
                <h2>Add Movie</h2>
                <button class="px-2 py-11 bg-danger border-0 rounded-5 text-white" id="closeModal">X</button>
            </div>

            <form id="addMovieForm" enctype="multipart/form-data" novalidate>
    <div class="mb-3">
        <label for="name" class="form-label">Movie Name:</label>
        <input 
            type="text" 
            class="form-control" 
            id="name" 
            name="name" 
            placeholder="Enter movie name" 
            required 
            pattern="^[a-zA-Z0-9 ]+$" 
            title="Only letters, numbers, and spaces are allowed.">
        <div class="text-danger" id="nameError"></div>
    </div>

    <div class="mb-3">
        <label for="category" class="form-label">Category:</label>
        <input 
            type="text" 
            class="form-control" 
            id="category" 
            name="category" 
            placeholder="Enter category" 
            required>
        <div class="text-danger" id="categoryError"></div>
    </div>

    <div class="mb-3">
        <label for="description" class="form-label">Description:</label>
        <textarea 
            class="form-control" 
            id="description" 
            name="description" 
            rows="4" 
            placeholder="Enter movie description" 
            required 
            minlength="10" 
            maxlength="500"></textarea>
        <div class="text-danger" id="descriptionError"></div>
    </div>

    <div class="mb-3">
        <label for="time_period" class="form-label">Time Period:</label>
        <input 
            type="text" 
            class="form-control" 
            id="time_period" 
            name="time_period" 
            placeholder="Enter time period (e.g., 2h 30m)" 
            pattern="^([0-9]{1,2}h [0-5]?[0-9]m)?$" 
            title="Enter time in the format: '2h 30m'">
        <div class="text-danger" id="timePeriodError"></div>
    </div>

    <div class="mb-3">
    <label for="tagOptions" class="form-label">Tags:</label>
    <select class="form-control" id="tagOptions" name="tagOptions" required>
        <option value="">Select an option</option>
        <option value="TrendingNow">Trending Now</option>
        <option value="Upcoming">Upcoming</option>
        <option value="NowShowing">Now Showing</option>
    </select>
    <div class="text-danger" id="tagOptionsError"></div>
</div>
                
                <div class="mb-3">
    <label class="form-label">Select Show Times:</label>
    <div>
        <div class="form-check">
            <input class="form-check-input" type="checkbox" id="time1" name="timeOptions[]" value="09.00AM">
            <label class="form-check-label" for="time1">09:00 AM</label>
        </div>
        <div class="form-check">
            <input class="form-check-input" type="checkbox" id="time2" name="timeOptions[]" value="12.00PM">
            <label class="form-check-label" for="time2">12:00 PM</label>
        </div>
        <div class="form-check">
            <input class="form-check-input" type="checkbox" id="time3" name="timeOptions[]" value="4.00PM">
            <label class="form-check-label" for="time3">4:00 PM</label>
        </div>
        <div class="form-check">
            <input class="form-check-input" type="checkbox" id="time4" name="timeOptions[]" value="7.00PM">
            <label class="form-check-label" for="time4">7:00 PM</label>
        </div>
    </div>
    <div class="text-danger" id="timeOptionsError"></div>
</div>



    <div class="mb-3">
        <label for="thumbnail" class="form-label">Thumbnail (Image):</label>
        <input 
            type="file" 
            class="form-control" 
            id="thumbnail" 
            name="thumbnail" 
            accept="image/*" 
            required>
        <div class="text-danger" id="thumbnailError"></div>
    </div>

    <div class="mb-3">
        <label for="trailer" class="form-label">Movie Trailer (Video):</label>
        <input 
            type="file" 
            class="form-control" 
            id="trailer" 
            name="trailer" 
            accept="video/*" 
            required>
        <div class="text-danger" id="trailerError"></div>
    </div>

    <div class="d-flex justify-content-end">
        <button type="reset" class="btn btn-secondary me-2">Reset</button>
        <button type="button" id="submitBtn" class="btn btn-primary">Add Movie</button>
    </div>
</form>


        </div>
    </div>
    
    <!-- Modal Structure -->
<div id="movieModal" class="modal">
    <div class="modal-content">
        <div class="d-flex align-items-center justify-content-between">
                <h2>Edit Movie</h2>
                <button class="px-2 py-11 bg-danger border-0 rounded-5 text-white" onclick="closeModal()">×</button>
            </div>

        <div id="movieModalContent">
            <!-- Dynamic content goes here -->
        </div>
    </div>
</div>


    


    <script>
        window.onload = loadMovies();
        function loadMovies() {
            $("#moviesTable tbody tr").remove();
    $.ajax({
        url: 'MoviesListServlet', // URL to fetch movie data
        type: 'GET',
        dataType: 'json',
        contentType: "application/json;charset=utf-8",
        success: function (data) {
            console.log(data);
            var rows = '';
            $.each(data, function (index, movie) {
                    rows += "<tr>"
                        + "<td class='producttd'>" + movie.movie_name + "</td>"
                        + "<td class='producttd'>" + movie.genre + "</td>"
                        + "<td class='producttd'>" + movie.description + "</td>"
                        + "<td class='producttd'>" + movie.duration + "</td>"
                        + "<td class='producttd'>" + movie.tags + "</td>"
                        + "<td><button type='button' class='modal-btn rounded-5 px-4 py-2 text-danger border-0 bg-white fw-bold' onclick='deleteMovie(" + movie.movie_id + ")'>Delete</button> &nbsp&nbsp"
                        + "<button type='button' class='modal-btn rounded-5 px-4 py-2 text-light-subtle border-0 bg-white fw-bold' data-movie-id='" + movie.movie_id + "'>Edit</button>"
                        + "</td>"
                        + "</tr>";
                });
                $('#moviesTable tbody').append(rows);
                new DataTable('#moviesTable');

            // Attach click events to delete buttons
            
            $('.modal-btn').off('click').on('click', function () {
                var movieId = $(this).data('movie-id');
                openModal(movieId);
            });
        },
        error: function (xhr, status, error) {
            alert('Error fetching movies data: ' + error);
        }
    });
}
    </script>
    
    <script>
        function openModal(movieId) {
            // Fetch movie details via AJAX
            $.ajax({
                url: 'EditMovieServlet',
                type: 'GET',
                data: { movie_id: movieId },
                success: function (response) {
                    // Assuming the response contains the JSP rendered content for the form
                    $('#movieModalContent').html(response); // Load the form into the modal
                    $('#movieModal').show(); // Show the modal
                },
                error: function (xhr, status, error) {
                    console.log('Error fetching movie detail: ' + error);
                }
            });
        }

        // Close modal function
        function closeModal() {
            $('#movieModal').hide();
        }

    </script>
    
    
      <script>
    function deleteMovie(movieId) {
        
        // Show confirmation dialog using SweetAlert
        Swal.fire({
            title: 'Are you sure?',
            text: "Do you want to delete this movie? This action cannot be undone.",
            icon: 'warning',
            showCancelButton: true,
            confirmButtonColor: '#3085d6',
            cancelButtonColor: '#d33',
            confirmButtonText: 'Yes, delete it!',
            cancelButtonText: 'Cancel'
        }).then((result) => {
            if (result.isConfirmed) {
                // Proceed with deletion if confirmed
                $.ajax({
                    url: 'DeleteMovieServlet',  // Ensure this URL is correct
                    type: 'POST',              // Using POST method
                    data: { movie_id: movieId }, // Send movie_id as data
                    success: function(response) {
                        // Show success message with SweetAlert
                        Swal.fire({
                            icon: 'success',
                            title: 'Deleted!',
                            text: response,
                            confirmButtonText: 'OK'
                        }).then(() => {
                            location.reload(); // Reload the page after successful deletion
                        });
                    },
                    error: function(xhr, status, error) {
                        // Show error message with SweetAlert
                        Swal.fire({
                            icon: 'error',
                            title: 'Error',
                            text: 'Failed to delete the movie. Please try again.',
                            confirmButtonText: 'OK'
                        });
                    }
                });
            } else if (result.dismiss === Swal.DismissReason.cancel) {
                // Show cancel message if deletion is canceled
                Swal.fire({
                    icon: 'info',
                    title: 'Cancelled',
                    text: 'The movie has not been deleted.',
                    confirmButtonText: 'OK'
                });
            }
        });
    }
</script>

    <script>
    const modal = document.getElementById("myModal");
    const openModalBtn = document.getElementById("addMovie");
    const closeModalBtn = document.getElementById("closeModal");
    const modalForm = document.getElementById("modalForm");

    // Show the modal when the "Add Movie" button is clicked
    openModalBtn.addEventListener("click", function () {
        modal.style.display = "block";
    });

    // Close the modal when the "X" button is clicked
    closeModalBtn.addEventListener("click", function () {
        modal.style.display = "none";
    });

    // Close the modal when clicking outside the modal content
    window.addEventListener("click", function (event) {
        if (event.target === modal) {
            modal.style.display = "none";
        }
    });
    </script>
    <script>
    $(document).ready(function () {
    $('#submitBtn').click(function (event) {
        event.preventDefault(); // Prevent the default form submission
        var form = $('#addMovieForm')[0];
        var formData = new FormData(form);
        var isValid = true;
        
        // Clear previous error messages
        $('.text-danger').text('');
        
        // Validate video file size and type
        var trailerFile = $('#trailer')[0].files[0];
        if (trailerFile) {
            var maxSize = 50 * 1024 * 1024; // 50 MB
            var allowedTypes = ['video/mp4', 'video/mpeg', 'video/quicktime', 'video/x-msvideo'];
            
            if (trailerFile.size > maxSize) {
                $('#trailerError').text('Video file must be less than 50 MB.');
                isValid = false;
            }
            
            if (!allowedTypes.includes(trailerFile.type)) {
                $('#trailerError').text('Please upload a valid video file (MP4, MPEG, MOV, AVI).');
                isValid = false;
            }
        }
        
        // Previous validation checks remain the same
        if ($('input[name="timeOptions[]"]:checked').length === 0) {
            $('#timeOptionsError').text('Please select at least one show time.');
            isValid = false;
        }
        
        $('#addMovieForm input, #addMovieForm textarea, #addMovieForm select').each(function () {
            var field = $(this);
            var errorId = field.attr('id') + 'Error';
            var errorMessage = '';
            
            if (!field[0].checkValidity()) {
                if (field[0].validity.valueMissing) {
                    errorMessage = 'This field is required.';
                } else if (field[0].validity.patternMismatch) {
                    errorMessage = field.attr('title') || 'Invalid format.';
                } else if (field[0].validity.typeMismatch) {
                    errorMessage = 'Please enter a valid value.';
                } else if (field[0].validity.tooShort || field[0].validity.tooLong) {
                    errorMessage = 'Please meet the length requirements.';
                }
                $('#' + errorId).text(errorMessage);
                isValid = false;
            }
        });
        
        // Proceed with AJAX request if valid
        if (isValid) {
            $.ajax({
                url: 'AddMovieServlet',
                type: 'POST',
                data: formData,
                processData: false,
                contentType: false,
                success: function (response) {
                    Swal.fire({
                        icon: 'success',
                        title: 'Success',
                        text: response,
                        confirmButtonText: 'OK'
                    }).then((result) => {
                        if (result.isConfirmed) {
                            location.reload();
                        }
                        $('#addMovieForm')[0].reset();
                    });
                },
                error: function (xhr, status, error) {
                    Swal.fire({
                        icon: 'error',
                        title: 'Error',
                        text: 'Failed to add movie. Please try again.',
                        confirmButtonText: 'OK'
                    });
                }
            });
        } else {
            // Scroll to the first invalid field
            const firstInvalidField = $('#addMovieForm').find(':invalid').first();
            if (firstInvalidField.length) {
                $('html, body').animate({
                    scrollTop: firstInvalidField.offset().top - 20
                }, 500);
                firstInvalidField.focus();
            }
        }
    });
});
</script>


<script>
        function editMovie(movieId) {
    $("#updateMovieBtn").on("click", function () {
        // Show loading message
        $("#loadingMessage").show();

        // Collect form data
        var formData = $("#editMovieForm").serialize();

        // Send AJAX request
        $.ajax({
            url: 'EditMovieServlet',
            type: 'POST',
            data: formData,
            success: function (response) {
                // Hide loading message
                $("#loadingMessage").hide();
                // Handle the response from the server
                alert(response);
            },
            error: function (xhr, status, error) {
                // Hide loading message
                $("#loadingMessage").hide();
                // Handle error
                alert("Error updating movie: " + error);
            }
        });
    });
};

    </script>
    
<script>
    function saveMovieDetails(movieId) {
    // Ask for confirmation before proceeding
    Swal.fire({
        title: 'Are you sure?',
        text: 'Do you want to save changes to this movie?',
        icon: 'warning',
        showCancelButton: true,
        confirmButtonColor: '#3085d6',
        cancelButtonColor: '#d33',
        confirmButtonText: 'Yes, save it!',
        cancelButtonText: 'Cancel'
    }).then((result) => {
        if (result.isConfirmed) {
            // Create FormData object
            var formData = new FormData($('#editMovieForm')[0]);
            
            // Send AJAX request
            $.ajax({
                url: 'EditMovieServlet',
                type: 'POST',
                data: formData,
                processData: false,  // Important for file uploads
                contentType: false,  // Important for file uploads
                success: function (response) {
                    // Show success message
                    Swal.fire({
                        icon: 'success',
                        title: 'Saved Successfully',
                        text: response,
                        confirmButtonText: 'OK'
                    }).then(() => {
                        // Close modal and reload the table
                        $('#movieModal').hide(); // Hide the modal
                        loadMovies(); // Reload the table to reflect updated data
                    });
                },
                error: function (xhr, status, error) {
                    // Show error message
                    Swal.fire({
                        icon: 'error',
                        title: 'Error',
                        text: 'Error updating movie: ' + error,
                        confirmButtonText: 'OK'
                    });
                }
            });
        }
    });
}
</script>

</body>
</html>
