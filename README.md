# Ocean View Resort - Hotel Reservation System

A simple, academic-level Java JSP/Servlet web application for managing hotel reservations with role-based access control (Admin & Staff).

## Features

### Core Functionality
- **User Authentication & Authorization**
  - Login system for Admin and Staff users
  - Role-based access control
  - Staff registration with validation

- **Reservation Management**
  - Add new reservations with unique reservation numbers
  - View all reservations
  - Update and delete reservations (Admin only)
  - Detailed reservation information display

- **Billing System**
  - Automatic bill calculation based on room type and nights
  - Admin-controlled discount application
  - Clear bill display with itemization

- **Room & Pricing Management** (Admin only)
  - Manage room types
  - Update room pricing dynamically
  - View all room types and current rates

- **Availability Calendar**
  - Visual calendar showing booked and available dates
  - Monthly view with filtering by room type
  - Prevents booking conflicts

- **Reports & Analytics** (Admin only)
  - Total reservations count
  - Estimated revenue calculation
  - Staff member listing and profiles

- **Help Section**
  - Comprehensive system guidelines
  - User instructions for all features
  - Contact information

## Technical Stack

- **Backend**: Java 11, JSP, Servlet 4.0
- **Database**: H2 (embedded, no setup required)
- **Build**: Maven 3.6+
- **Design Patterns Used**:
  - **DAO Pattern**: Separation of data access logic
  - **Service Pattern**: Business logic encapsulation
  - **Strategy Pattern**: Discount calculation strategies
  - **Factory Pattern**: DAO and Discount strategy creation
  - **Singleton Pattern**: Database connection management

## Project Structure

```
src/
├── main/
│   ├── java/org/example/hotelrs/
│   │   ├── model/              # Data models (User, Reservation, RoomType, Bill)
│   │   ├── dao/                # Data Access Objects interfaces
│   │   │   └── jdbc/           # JDBC implementations
│   │   ├── service/            # Business logic services
│   │   ├── strategy/           # Discount strategies
│   │   ├── util/               # Utilities (DB connection, validation, security)
│   │   └── web/                # Servlets and filters
│   ├── resources/
│   │   ├── db.properties       # Database configuration
│   │   └── schema.sql          # Database schema
│   └── webapp/
│       ├── index.jsp           # Home page
│       └── WEB-INF/
│           ├── web.xml         # Servlet configuration
│           └── views/          # JSP pages
```

## Database Schema

### Users Table
- id, username, password (SHA-256), role, full_name

### Room Types Table
- id, name, price_per_night

### Reservations Table
- id, reservation_no (unique), guest_name, address, contact_no
- room_type_id, check_in, check_out, created_by

## Setup & Running

### Prerequisites
- Java 11+
- Maven 3.6+
- Tomcat 9+ (or any Servlet 4.0 compatible container)

### Build
```bash
cd Hotel_R_S
mvn clean package
```

### Deploy
1. Copy the generated `Hotel_R_S.war` file to Tomcat's `webapps` folder
2. Start Tomcat
3. Access the application at `http://localhost:8080/Hotel_R_S`

### Default Credentials
- **Admin**: username: `admin` | password: `admin123`
- **Staff**: username: `staff` | password: `staff123`

## Key Implementation Details

### User Authentication
- Passwords stored as SHA-256 hashes
- Session-based authentication with AuthFilter
- Role-based access control using WebUtil helper

### Reservation Validation
- Phone number validation (9-15 digits with optional +)
- Date range validation (check-out > check-in)
- Duplicate booking prevention via overlap checking
- Auto-generated unique reservation numbers

### Billing Strategy
- Base bill = nights × room_price_per_night
- Optional discount applied as percentage
- Supports no discount or custom percentage discount

### Database Management
- H2 embedded database (auto-initialized on startup)
- DatabaseInitializer listener creates schema and seeds data
- Connection pooling via DbConnectionManager singleton

## Available JSP Pages

1. **index.jsp** - Home/landing page
2. **login.jsp** - User login
3. **register.jsp** - Staff registration
4. **dashboard.jsp** - Main menu with statistics
5. **addReservation.jsp** - Create new reservation
6. **viewReservations.jsp** - List all reservations
7. **reservationDetails.jsp** - View specific reservation
8. **billing.jsp** - Generate and view bills
9. **availability.jsp** - Room availability calendar
10. **roomTypes.jsp** - Admin panel for room management
11. **reports.jsp** - Admin analytics dashboard
12. **help.jsp** - System guidelines and documentation

## API Endpoints

### Servlets
- `/login` - Authentication (GET/POST)
- `/logout` - Session termination (GET)
- `/register` - Staff registration (GET/POST)
- `/dashboard` - Main dashboard (GET)
- `/reservation` - Reservation CRUD operations (GET/POST)
- `/billing` - Bill generation (GET/POST)
- `/availability` - Calendar view (GET)
- `/roomTypes` - Room management (GET/POST) - Admin only
- `/reports` - Analytics (GET) - Admin only
- `/help` - Help documentation (GET)

## Security Features

- Password hashing using SHA-256
- Input validation on all forms
- SQL injection prevention via prepared statements
- Role-based access control on sensitive operations
- Session-based authentication with automatic redirect for unauthorized access

## Error Handling

- Comprehensive validation messages for invalid entries
- User-friendly error pages
- Validation prevents:
  - Invalid phone numbers
  - Overlapping reservations
  - Negative prices
  - Future check-out dates before check-in

## Future Enhancements

- Multi-language support
- PDF bill export
- Email notifications
- Advanced analytics and reporting
- Payment integration
- Guest feedback system
- Room images and descriptions

## Notes

- This is a student-level project designed for learning purposes
- Suitable for academic coursework in web development
- Demonstrates fundamental design patterns and best practices
- Scalable architecture for small to medium hotel operations

## Support

For questions or issues, refer to the Help section within the application or contact support.

---

**Version**: 1.0
**Last Updated**: March 2026

