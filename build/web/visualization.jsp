<%
    String role = (String) session.getAttribute("role");
    String username = (String) session.getAttribute("username");

    if (role == null || !"admin".equals(role)) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Feedback Visualization</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.3/css/bootstrap.min.css" integrity="sha512-jnSuA4Ss2PkkikSOLtYs8BlYIeeIK1h99ty4YfvRPAlzr377vr3CXDb7sb7eEEBYjDtcYj+AjBH3FLv5uSJuXg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
    <link rel="stylesheet" href="https://cdn.datatables.net/1.13.5/css/jquery.dataTables.min.css">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.datatables.net/1.13.5/js/jquery.dataTables.min.js"></script>
    <style>
        body {
            background: linear-gradient(rgba(0, 0, 0, 0.9),rgba(0, 0, 0, 0.9),rgba(0, 0, 0),rgba(0, 0, 0)), url(asset/images/admin-bg.jpg) no-repeat center;
            background-size: cover;
        }
        .navbar a {
            text-decoration: none;
            color: #fff;
            font-size: 14px;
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
<body class="vh-100 overflow-hidden">
    <jsp:include page="partials/navbar.jsp" />
        <div class="container text-white" style="margin-top: 80px">
    <h2 class="mb-5 fw-bold">Feedback Visualization</h2>
    <table id="feedbackTable" class="display fw-normal bg-transparent h-100" style="width:100%">
        <thead>
            <tr>
                <th>Customer Name</th>
                <th>Feedback Text</th>
                <th>Rating</th>
                <th>Number of Feedbacks</th>
            </tr>
        </thead>
        <tbody>
            <!-- Data will be dynamically loaded here -->
        </tbody>
    </table>
    </div>

    <script>
        $(document).ready(function () {
            // Initialize DataTable
            const table = $('#feedbackTable').DataTable();

            // Fetch data from the servlet
            $.ajax({
                url: 'FeedbackVisualizationServlet',
                method: 'GET',
                dataType: 'json',
                success: function (data) {
                    // Loop through the data and add rows to the DataTable
                    data.forEach(item => {
                        table.row.add([
                            item.customer_name || 'N/A', // Handle null values
                            item.feedback_text || 'No Feedback', // Handle null values
                            item.rating,
                            item.count
                        ]).draw(false);
                    });
                },
                error: function (xhr, status, error) {
                    console.error('Failed to fetch feedback data:', error);
                }
            });
        });
    </script>
</body>
</html>
