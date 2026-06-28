# HomeNursing - Features Specification

## 1. Overview

This document defines all system features for CareConnect application. The system is divided into two main roles:

- Patient (Service Requester)
- Nurse (Service Provider)

Each feature is designed to support real-world home healthcare workflows.

---

## 2. Authentication Features

### 2.1 Login
- Email & Password login
- Role-based login (Patient / Nurse)
- Input validation
- Error handling

### 2.2 Register
- Create new account
- Select role (Patient or Nurse)
- Basic profile setup
- Store user data in database

### 2.3 Logout
- Clear session
- Redirect to login screen

---

## 3. Patient Features

### 3.1 Home Screen
- View nearby nurses
- Display nurse list sorted by distance
- Quick access to booking

### 3.2 Nurse Profile
- View nurse details:
  - Name
  - Rating
  - Experience
  - Services
  - Price
  - Distance

### 3.3 Booking System
- Create service request
- Select service type
- Choose location
- Send request to nurse

### 3.4 Booking Tracking
- View booking status:
  - Pending
  - Accepted
  - On the way
  - Completed
  - Cancelled

### 3.5 Rating System
- Rate nurse after service
- Leave feedback comment

---

## 4. Nurse Features

### 4.1 Dashboard
- View incoming requests
- View active bookings
- View availability status

### 4.2 Request Management
- Accept request
- Reject request
- Update request status

### 4.3 Availability Control
- Set online/offline status
- Control visibility in search results

---

## 5. Location Features

### 5.1 Current Location Tracking
- Get user GPS location
- Update location in real-time

### 5.2 Nearby Nurses
- Calculate distance between patient and nurses
- Sort nurses by proximity
- Filter available nurses only

---

## 6. Notification Features

### 6.1 Push Notifications
- New booking request
- Request accepted/rejected
- Status updates

---

## 7. Booking System Features

### 7.1 Request Lifecycle

Booking goes through the following states:

- Pending
- Accepted
- On the way
- Started
- Completed
- Cancelled

### 7.2 Booking Rules
- Only available nurses can receive requests
- One active booking per patient
- Status updates must be real-time

---

## 8. Profile Features

### Patient Profile
- Personal information
- Booking history

### Nurse Profile
- Professional information
- Experience
- Ratings
- Service pricing

---

## 9. System Constraints

- Offline mode limited support
- Location permission required
- Firebase authentication required
- Real-time updates required for bookings

---

## 10. Feature Priority

### High Priority (MVP)
- Authentication
- Booking system
- Nurse discovery
- Location tracking

### Medium Priority
- Notifications
- Rating system

### Low Priority (Future)
- Chat system
- Payments
- Admin dashboard

---