# City Max – Cinema Management and Movie Ticket Reservation System

![Java](https://img.shields.io/badge/Java-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Bootstrap](https://img.shields.io/badge/Bootstrap-7952B3?style=for-the-badge&logo=bootstrap&logoColor=white)
![JavaScript](https://img.shields.io/badge/JavaScript-F7DF1E?style=for-the-badge&logo=javascript&logoColor=black)
![Stripe](https://img.shields.io/badge/Stripe-635BFF?style=for-the-badge&logo=stripe&logoColor=white)
![Apache Tomcat](https://img.shields.io/badge/Apache_Tomcat-F8DC75?style=for-the-badge&logo=apachetomcat&logoColor=black)

## Project Overview

City Max is a web-based cinema management and movie ticket
reservation system developed using Java, JSP, Servlets,
and MySQL.

The system allows customers to browse movies, view movie
details and trailers, select showtimes, reserve cinema
seats, make online payments, and submit feedback.

The application also provides an administrative dashboard
for managing movies, monitoring seat reservations, and
visualizing customer feedback.

## Key Features

### Customer Features

- User registration and login
- Browse available movies
- View movie details and trailers
- Select available movie showtimes
- Interactive cinema seat selection
- Online ticket reservations
- Stripe payment integration
- Reservation confirmation emails
- Customer feedback submission
- Cinema location and information
- User logout functionality

### Administrator Features

- Administrative dashboard
- Add new movies
- View available movies
- Update movie information
- Delete movies
- Manage movie showtime information
- Upload movie images and trailers
- Monitor seat availability and reservations
- View customer feedback
- Customer feedback visualization

### Authentication and Integration

- Password hashing using BCrypt
- HTTP session management
- User role handling
- JDBC database connectivity
- PreparedStatement for database operations
- Stripe Checkout integration
- Stripe webhook handling
- Email integration using JavaMail

## Technologies Used

| Category | Technologies |
|---|---|
| Frontend | HTML, CSS, JavaScript, Bootstrap, jQuery |
| Backend | Java, JSP, Java Servlets |
| Database | MySQL |
| Database Connectivity | JDBC |
| Authentication | BCrypt, HTTP Sessions |
| Payment Gateway | Stripe API |
| Email Services | JavaMail |
| JSON Processing | Gson, Jackson |
| Application Server | Apache Tomcat |
| Build Tool | Apache Ant |
| Development Environment | Apache NetBeans |

## Programming Concepts Applied

- Object-Oriented Programming (OOP)
- Classes and Objects
- Encapsulation
- Client-Server Architecture
- Data Access Object (DAO) Pattern
- Servlet and JSP Development
- HTTP Request and Response Handling
- Session Management
- CRUD Operations
- Exception Handling
- JDBC Database Connectivity
- Password Hashing
- Third-Party API Integration
- JSON Data Processing

## System Architecture

The application follows a client-server architecture,
where JSP pages provide the user interface, Java Servlets
handle application requests, and JDBC communicates with
the MySQL database.

```text
         Client Browser
               |
               v
   JSP / HTML / CSS / JavaScript
               |
               v
         Java Servlets
               |
               v
      DAO / JDBC / Utilities
               |
               v
         MySQL Database

External Integrations:
- Stripe Payment Gateway
- JavaMail Email Service
```

## Project Structure

```text
city-max/
|
|-- src/
|   |-- java/
|       |-- com/
|           |-- example/
|           |   |-- servlet/
|           |   |-- utils/
|           |
|           |-- movieapp/
|               |-- dao/
|               |-- model/
|
|-- web/
|   |-- asset/
|   |-- partials/
|   |-- WEB-INF/
|   |-- META-INF/
|   |-- JSP Pages
|
|-- nbproject/
|-- build.xml
|-- .gitignore
|-- README.md
```

## Database

The application uses MySQL to manage information related to:

- User accounts
- Movies
- Movie showtimes
- Cinema seats
- Ticket reservations
- Customer feedback

Database operations are performed using JDBC and SQL queries.

## Getting Started

### Prerequisites

- Java Development Kit (JDK 21)
- Apache NetBeans IDE
- Apache Tomcat 9
- MySQL Server
- MySQL Connector/J
- Stripe test account
- JavaMail and other required Java libraries

### Installation and Configuration

1. Clone or download the repository.
2. Open the project in Apache NetBeans.
3. Configure Apache Tomcat as the application server.
4. Resolve any missing Java library references.
5. Create and configure the required MySQL database.
6. Configure local database credentials.
7. Configure Stripe test API credentials.
8. Configure email service credentials.
9. Clean and build the project.
10. Run the application using Apache Tomcat.

### Database Configuration

- Host: localhost
- Port: 3306
- Database: abc

The database schema must be configured separately,
as a database initialization script is not currently
included in the repository.

### Security Note

Use local development credentials and Stripe test keys.
Do not commit actual database passwords, email passwords,
private API keys, or personal customer information.

## Learning Outcomes

This project demonstrates practical experience in:

- Developing full-stack Java web applications
- Designing dynamic web interfaces using JSP
- Implementing backend functionality using Servlets
- Integrating Java applications with MySQL
- Managing user authentication and sessions
- Implementing movie and reservation management
- Integrating third-party payment services
- Sending automated confirmation emails
- Applying object-oriented programming concepts
- Managing external Java libraries

## Future Improvements

- Environment-based credential management
- Stronger role-based access control
- Enhanced input validation
- Improved seat reservation concurrency handling
- Improved payment verification
- Database initialization script
- Automated unit and integration testing
- Responsive user interface improvements
- Docker-based deployment
- CI/CD pipeline integration
