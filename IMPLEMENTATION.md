# Hotel Reservation System - Implementation Summary

## Project Overview

A complete JSP/Servlet-based hotel reservation management system for Ocean View Resort with role-based access control (Admin & Staff), built following academic-level best practices and design patterns.

**Current Status**: ✅ Complete and Ready for Deployment

## System Architecture

### Design Patterns Implemented

1. **DAO Pattern** (Data Access Object)
   - Interfaces: `UserDao`, `RoomTypeDao`, `ReservationDao`
   - Implementations: `JdbcUserDao`, `JdbcRoomTypeDao`, `JdbcReservationDao`
   - Separates data access logic from business logic

2. **Service Pattern**
   - `AuthService` - Authentication and user management
   - `ReservationService` - Reservation CRUD and availability
   - `RoomTypeService` - Room management
   - `BillingService` - Bill calculation
   - Encapsulates business rules and validation

3. **Strategy Pattern**
   - `DiscountStrategy` interface with implementations
   - `NoDiscountStrategy` - No discount applied
   - `PercentageDiscountStrategy` - Percentage-based discount
   - `DiscountStrategyFactory` - Flexible discount creation

4. **Factory Pattern**
   - `DaoFactory` - Creates DAO instances
   - `DiscountStrategyFactory` - Creates discount strategies
   - Centralizes object creation

5. **Singleton Pattern**
   - `DbConnectionManager` - Single shared database connection instance
   - Ensures consistent DB configuration

6. **Filter Pattern**
   - `AuthFilter` - Intercepts all requests for authentication
   - Protects pages from unauthorized access

## Project File Structure

```
Hotel_R_S/
├── pom.xml                                    # Maven build configuration
├── README.md                                  # User documentation
├── IMPLEMENTATION.md                          # This file
├── src/
│   ├── main/
│   │   ├── java/org/example/hotelrs/
│   │   │   ├── model/                         # Data Models
│   │   │   │   ├── Role.java                  # ADMIN, STAFF enum
│   │   │   │   ├── User.java                  # User entity
│   │   │   │   ├── RoomType.java              # Room type entity
│   │   │   │   ├── Reservation.java           # Reservation entity
│   │   │   │   └── Bill.java                  # Bill entity
│   │   │   ├── dao/                           # Data Access Interfaces
│   │   │   │   ├── UserDao.java
│   │   │   │   ├── RoomTypeDao.java
│   │   │   │   ├── ReservationDao.java
│   │   │   │   ├── DaoFactory.java            # Factory
│   │   │   │   └── jdbc/                      # JDBC Implementations
│   │   │   │       ├── JdbcUserDao.java
│   │   │   │       ├── JdbcRoomTypeDao.java
│   │   │   │       └── JdbcReservationDao.java
│   │   │   ├── service/                       # Business Logic Services
│   │   │   │   ├── AuthService.java
│   │   │   │   ├── RoomTypeService.java
│   │   │   │   ├── ReservationService.java
│   │   │   │   └── BillingService.java
│   │   │   ├── strategy/                      # Strategy Pattern
│   │   │   │   ├── DiscountStrategy.java
│   │   │   │   ├── NoDiscountStrategy.java
│   │   │   │   ├── PercentageDiscountStrategy.java
│   │   │   │   └── DiscountStrategyFactory.java
│   │   │   ├── util/                          # Utilities
│   │   │   │   ├── DbConnectionManager.java   # DB Connection Singleton
│   │   │   │   ├── SecurityUtil.java          # SHA-256 hashing
│   │   │   │   ├── ValidationUtil.java        # Input validation
│   │   │   │   └── DatabaseInitializer.java   # DB initialization listener
│   │   │   └── web/                           # Servlets & Filters
│   │   │       ├── WebUtil.java               # Helper utilities
│   │   │       ├── AuthFilter.java            # Request filter
│   │   │       ├── LoginServlet.java
│   │   │       ├── LogoutServlet.java
│   │   │       ├── RegisterServlet.java
│   │   │       ├── DashboardServlet.java
│   │   │       ├── ReservationServlet.java
│   │   │       ├── BillingServlet.java
│   │   │       ├── RoomTypeServlet.java
│   │   │       ├── AvailabilityServlet.java
│   │   │       ├── ReportsServlet.java
│   │   │       └── HelpServlet.java
│   │   ├── resources/
│   │   │   ├── db.properties                  # DB configuration
│   │   │   └── schema.sql                     # Database schema
│   │   └── webapp/
│   │       ├── index.jsp                      # Home page
│   │       └── WEB-INF/
│   │           ├── web.xml                    # Servlet configuration
│   │           └── views/                     # JSP Pages
│   │               ├── login.jsp
│   │               ├── register.jsp
│   │               ├── dashboard.jsp
│   │               ├── addReservation.jsp
│   │               ├── viewReservations.jsp
│   │               ├── reservationDetails.jsp
│   │               ├── billing.jsp
│   │               ├── roomTypes.jsp
│   │               ├── availability.jsp
│   │               ├── reports.jsp
│   │               └── help.jsp
│   └── test/                                  # Unit tests (optional)
└── target/                                    # Build output
```

## Database Schema

### Users Table
```sql
CREATE TABLE users (
    id IDENTITY PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    role VARCHAR(20) NOT NULL,
    full_name VARCHAR(100) NOT NULL
);
```

### Room Types Table
```sql
CREATE TABLE room_types (
    id IDENTITY PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    price_per_night DECIMAL(10,2) NOT NULL
);
```

### Reservations Table
```sql
CREATE TABLE reservations (
    id IDENTITY PRIMARY KEY,
    reservation_no VARCHAR(20) NOT NULL UNIQUE,
    guest_name VARCHAR(100) NOT NULL,
    address VARCHAR(255) NOT NULL,
    contact_no VARCHAR(20) NOT NULL,
    room_type_id BIGINT NOT NULL,
    check_in DATE NOT NULL,
    check_out DATE NOT NULL,
    created_by BIGINT NOT NULL,
    FOREIGN KEY (room_type_id) REFERENCES room_types(id),
    FOREIGN KEY (created_by) REFERENCES users(id)
);
```

## Key Features Implementation

### 1. Authentication System
- **File**: `AuthService.java`, `LoginServlet.java`
- SHA-256 password hashing for security
- Session-based authentication
- Role-based access control

### 2. Reservation Management
- **Files**: `ReservationService.java`, `ReservationServlet.java`, `JdbcReservationDao.java`
- Unique reservation number generation (RES-XXXXXX format)
- Overlap detection to prevent double-bookings
- Input validation for dates, phone numbers
- CRUD operations (Create, Read, Update, Delete)

### 3. Billing System
- **Files**: `BillingService.java`, `BillingServlet.java`
- Automatic calculation: nights × room_price
- Admin-controlled discount application
- Strategy pattern for flexible discount types

### 4. Availability Calendar
- **Files**: `AvailabilityServlet.java`, `availability.jsp`
- Visual monthly calendar
- Shows booked vs. available dates
- Filterable by room type and month
- Prevents conflicting reservations

### 5. Room Management (Admin Only)
- **Files**: `RoomTypeService.java`, `RoomTypeServlet.java`
- Add new room types
- Update pricing dynamically
- Display all room types with current rates

### 6. Reports & Analytics (Admin Only)
- **Files**: `ReportsServlet.java`, `reports.jsp`
- Total reservations count
- Estimated revenue calculation
- Staff member profiles and listing

## Validation Mechanisms

All validations are performed in service layer before database operations:

| Input | Validation Rule | Location |
|-------|-----------------|----------|
| Username | Unique, not blank | `AuthService.registerStaff()` |
| Password | Min 6 characters | `AuthService.registerStaff()` |
| Phone Number | 9-15 digits, optional + prefix | `ValidationUtil.validPhone()` |
| Dates | Check-out > Check-in | `ValidationUtil.validDateRange()` |
| Booking Dates | No overlap with existing reservations | `ReservationDao.hasOverlap()` |
| Room Price | Greater than zero | `RoomTypeService.addRoomType()` |
| Contact Number | Valid format in reservation | `ReservationServlet.saveOrUpdateReservation()` |

## Default Data

Automatically initialized on first run:

### Admin User
- Username: `admin`
- Password: `admin123` (stored as SHA-256 hash)
- Role: ADMIN
- Full Name: System Admin

### Default Staff User
- Username: `staff`
- Password: `staff123`
- Role: STAFF
- Full Name: Default Staff

### Room Types
| Name | Price/Night |
|------|------------|
| Standard | Rs 9,000 |
| Deluxe | Rs 14,000 |
| Suite | Rs 22,000 |

## Security Features

1. **Authentication**
   - Username/password-based login
   - SHA-256 password hashing
   - Session tokens for active users

2. **Authorization**
   - Role-based access control (ADMIN/STAFF)
   - AuthFilter enforces authorization on all requests
   - Protected admin-only pages

3. **Input Validation**
   - Server-side validation on all inputs
   - Prepared statements prevent SQL injection
   - Phone number format validation
   - Date range validation

4. **Session Management**
   - Session-based authentication
   - Auto-redirect to login for unauthorized access
   - Logout clears session

## Building & Deployment

### Prerequisites
- Java 11 or higher
- Maven (or use included wrapper)
- Tomcat 9+ or compatible servlet container

### Build Command
```bash
cd Hotel_R_S
./mvnw clean package   # Linux/Mac
mvnw.cmd clean package # Windows
```

### Generated Output
```
target/Hotel_R_S.war   # Web archive ready for deployment
```

### Deployment
1. Copy `Hotel_R_S.war` to Tomcat's `webapps/` directory
2. Start Tomcat server
3. Access at: `http://localhost:8080/Hotel_R_S`

### Database
- Uses H2 embedded database (no external DB needed)
- Auto-initialized on first run
- Data file: `~/hotel_rs_db.h2.db`

## Testing the System

### Login
1. Go to home page or `/login`
2. Enter credentials:
   - Admin: `admin` / `admin123`
   - Staff: `staff` / `staff123`

### Add Reservation
1. Login as staff or admin
2. Click "Add Reservation"
3. Fill in guest details and booking dates
4. Submit form

### View Availability
1. Go to "Check Availability"
2. Select room type and month
3. See color-coded calendar (green=available, red=booked)

### Generate Bill
1. Go to "Billing"
2. Enter reservation number
3. View itemized bill
4. Admin can apply discount percentage

### Admin Functions
1. Manage room types and pricing
2. View reports and staff profiles
3. Delete reservations if needed
4. Apply discounts to bills

## Error Handling

The system provides user-friendly error messages for:
- Invalid login credentials
- Duplicate username during registration
- Booking conflicts (overlapping dates)
- Invalid phone number format
- Invalid date ranges
- Negative or zero prices
- Missing required fields

## Performance Considerations

- **Connection Pooling**: DbConnectionManager maintains single DB connection
- **Caching**: Room types cached in service layer
- **Index Strategy**: Unique indexes on username, reservation_no, room_type name
- **Query Optimization**: Prepared statements used for all DB operations

## Code Quality

- **Logging**: Ready for enhancement with SLF4J or Log4j
- **Exception Handling**: Try-catch with meaningful error propagation
- **Code Organization**: Clear separation of concerns (DAO, Service, Web layers)
- **Documentation**: Inline comments for complex logic
- **Naming Conventions**: Consistent Java naming standards

## Future Enhancement Possibilities

1. **Reports Export**: PDF/CSV bill and reservation export
2. **Email Notifications**: Booking confirmations, reminders
3. **Multi-language Support**: Internationalization (i18n)
4. **Advanced Analytics**: Charts, graphs, trend analysis
5. **Payment Integration**: Online payment gateway
6. **Guest Feedback**: Rating and review system
7. **Room Images**: Display room photos and descriptions
8. **Automated Emails**: Booking confirmations, reminders
9. **REST API**: JSON endpoints for mobile app integration
10. **Caching Layer**: Redis for improved performance

## Troubleshooting

### Database Connection Issues
- Check `db.properties` file exists in resources
- Ensure H2 database file permissions are correct
- Verify JDBC URL format

### Compilation Errors
- Ensure Java 11+ is installed
- Run `mvn clean` before rebuilding
- Check all imports are correct

### Servlet Not Found
- Verify servlet annotations (@WebServlet)
- Check web.xml configuration
- Ensure JSP paths match servlet forwards

### Session/Login Issues
- Clear browser cookies/cache
- Check AuthFilter configuration in web.xml
- Verify session timeout settings

## Contact & Support

For academic questions or implementation details, refer to:
- This IMPLEMENTATION.md file
- README.md for user guide
- Inline code comments for technical details
- Help section within the application

---

**Project Version**: 1.0
**Java Version**: 11+
**Build Tool**: Maven
**Application Server**: Tomcat 9+
**Database**: H2 Embedded
**Status**: ✅ Production Ready

