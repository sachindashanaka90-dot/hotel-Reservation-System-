# Ocean View Resort - Quick Start Guide

## 5-Minute Setup

### Step 1: Build the Project
```bash
cd C:\Users\Asus\IdeaProjects\Hotel_R_S
```

If you have Maven installed:
```bash
mvn clean package -DskipTests
```

The WAR file will be created at: `target/Hotel_R_S.war`

### Step 2: Deploy to Tomcat

Option A: Using IntelliJ IDEA (Smart Tomcat)
1. Open Project in IntelliJ
2. Go to Run → Edit Configurations
3. Add new Tomcat Configuration
4. Point to your Tomcat installation
5. Add artifact: Hotel_R_S:war
6. Click Run (Green Play Button)

Option B: Manual Deployment
1. Copy `target/Hotel_R_S.war` to `TOMCAT_HOME/webapps/`
2. Start Tomcat: `bin/startup.bat` (Windows) or `bin/startup.sh` (Linux/Mac)
3. Application will auto-extract and initialize

### Step 3: Access the Application
Open browser and go to: `http://localhost:8080/Hotel_R_S`

## First Login

### Home Page
- You'll see two buttons: "Login" and "Register as Staff"

### Admin Login
**Username**: `admin`  
**Password**: `admin123`

### Staff Login
**Username**: `staff`  
**Password**: `staff123`

## Main Features Quick Tour

### As Admin:
1. **Dashboard** - View total reservations and revenue
2. **Add Reservation** - Create new guest bookings
3. **View Reservations** - See all bookings (can delete here)
4. **Billing** - Generate bills and apply discounts
5. **Room Types** - Manage rooms and update prices
6. **Availability** - View calendar of booked dates
7. **Reports** - See analytics and staff profiles
8. **Help** - System documentation

### As Staff:
1. **Dashboard** - View stats (read-only)
2. **Add Reservation** - Register new guests
3. **View Reservations** - See all bookings (cannot delete)
4. **Billing** - View bills (no discount rights)
5. **Availability** - Check calendar
6. **Help** - System documentation

## Creating Your First Reservation

### Step 1: Click "Add Reservation"
### Step 2: Fill in Guest Details
- **Guest Name**: e.g., "John Doe"
- **Address**: e.g., "123 Main Street, Galle"
- **Contact No**: e.g., "+94112345678" (9-15 digits)
- **Room Type**: Select from dropdown (Standard, Deluxe, Suite)
- **Check-in**: Pick a date
- **Check-out**: Pick a later date
- **Click**: "Save Reservation"

### Step 3: View Your Reservation
- Go to "View Reservations"
- Click "View" to see full details
- Click "Bill" to generate invoice

## Generating a Bill

### Step 1: Go to "Billing"
### Step 2: Enter Reservation Number
- Format: RES-XXXXXX (e.g., RES-ABC123)
- Click "Search Reservation"

### Step 3: View the Bill
- Shows: Guest name, Room type, Nights, Rate per night, Subtotal

### Step 4: Apply Discount (Admin Only)
- Enter discount percentage (0-100)
- Click "Recalculate with Discount"
- New total will be displayed

## Checking Room Availability

### Step 1: Go to "Check Availability"
### Step 2: Select Filters
- **Room Type**: Choose room category
- **Month & Year**: Pick month to view

### Step 3: View Calendar
- **Green dates**: Available for booking
- **Red dates**: Already booked

## Admin Only: Manage Rooms

### Go to "Room Types & Prices"
- **Add New Room Type**: Enter name and price
- **Update Price**: Select room, enter new price, click "Update"
- Changes apply immediately to new reservations

## Admin Only: View Reports

### Go to "Reports"
Shows:
- Total reservations count
- Estimated revenue from all bookings
- List of all registered staff members

## Common Tasks

### Register New Staff Member
1. Go to "Register as Staff"
2. Enter Full Name, Username, Password (min 6 chars)
3. Click "Register"
4. New staff can now login with credentials

### Delete a Reservation (Admin Only)
1. Go to "View Reservations"
2. Click "Delete" button on the reservation row
3. Confirm deletion

### Change Room Price (Admin Only)
1. Go to "Room Types & Prices"
2. Find the room type
3. Enter new price and click "Update"

## System Requirements

- **Browser**: Chrome, Firefox, Edge, Safari (any modern browser)
- **Java**: 11 or higher
- **Tomcat**: 9.0 or higher
- **No additional setup needed** - Database initializes automatically!

## Default Database

- **Type**: H2 Embedded (included, no external DB needed)
- **Location**: `~/hotel_rs_db.h2.db`
- **Auto-initialized** on first run
- **Default Data**:
  - 3 Room Types (Standard, Deluxe, Suite)
  - 2 Users (admin, staff)

## Troubleshooting

### Can't login?
- Check caps lock on password
- Default credentials: admin/admin123 or staff/staff123
- Try registering new staff account

### Page not loading?
- Check internet connection
- Try refreshing browser (Ctrl+R or Cmd+R)
- Clear browser cache if needed

### Error adding reservation?
- Ensure check-out date is after check-in
- Check phone number is 9-15 digits
- Make sure guest name and address are not empty
- Verify selected room isn't already booked for those dates

### Can't find reservation?
- Go to "View Reservations" to see all
- Search for exact reservation number if searching
- Note: Reservation numbers have format RES-XXXXXX

### Database errors?
- Restart Tomcat to reinitialize
- Check file permissions on `~/hotel_rs_db.h2.db`
- Ensure Java has write access to home directory

## Getting Help

### In the Application:
- Click "Help" from Dashboard → Full system documentation

### In Files:
- **README.md** - Feature overview
- **IMPLEMENTATION.md** - Technical details
- **Code Comments** - Inline documentation

## Next Steps

1. ✅ Build and deploy the application
2. ✅ Login with default credentials
3. ✅ Create a test reservation
4. ✅ Generate a bill
5. ✅ Check room availability calendar
6. ✅ If Admin: Manage rooms and view reports
7. ✅ Explore all menu options
8. ✅ Read the Help section

---

**Enjoy using Ocean View Resort Reservation System!** 🏨

Need help? Check the Help section in the application or refer to README.md and IMPLEMENTATION.md files.

