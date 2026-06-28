# HomeNursing — API Design

## 1. Overview

This document defines the full API structure of the **CareConnect** system.

Even though Firebase is used as the backend service, this API design follows a **REST-like architecture** to ensure:

- ✅ Clean Architecture compatibility
- ✅ Scalability
- ✅ Easy future migration to a custom backend
- ✅ Clear separation between layers

---

## 2. System Communication Flow

```
Flutter UI
    ↓
BLoC / Cubit
    ↓
Repository Layer
    ↓
Data Source (API / Firebase)
    ↓
Backend (Firebase Services)
```

---

## 3. Authentication APIs

### 3.1 Register User

```
POST /auth/register
```

**Request Body:**
```json
{
  "name": "string",
  "email": "string",
  "password": "string",
  "role": "patient | nurse"
}
```

**Response:**
```json
{
  "success": true,
  "userId": "string",
  "token": "string"
}
```

---

### 3.2 Login User

```
POST /auth/login
```

**Request Body:**
```json
{
  "email": "string",
  "password": "string"
}
```

**Response:**
```json
{
  "success": true,
  "userId": "string",
  "token": "string"
}
```

---

## 4. User APIs

### 4.1 Get User Profile

```
GET /users/{userId}
```

---

### 4.2 Update User Profile

```
PATCH /users/{userId}
```

**Request Body:**
```json
{
  "name": "string",
  "phone": "string",
  "image": "string"
}
```

---

### 4.3 Update User Location

```
PATCH /users/{userId}/location
```

**Request Body:**
```json
{
  "latitude": 0.0,
  "longitude": 0.0
}
```

---

## 5. Nurse APIs

### 5.1 Get Nearby Nurses

```
GET /nurses/nearby?lat=0&lng=0&radius=5
```

**Response:**
```json
[
  {
    "id": "string",
    "name": "string",
    "rating": 4.5,
    "distance": 2.3,
    "isAvailable": true
  }
]
```

---

### 5.2 Get Nurse Details

```
GET /nurses/{nurseId}
```

---

### 5.3 Update Nurse Availability

```
PATCH /nurses/{nurseId}/availability
```

**Request Body:**
```json
{
  "isAvailable": true
}
```

---

## 6. Booking APIs

### 6.1 Create Booking

```
POST /bookings
```

**Request Body:**
```json
{
  "patientId": "string",
  "nurseId": "string",
  "serviceType": "string",
  "location": {
    "latitude": 0.0,
    "longitude": 0.0
  }
}
```

---

### 6.2 Update Booking Status

```
PATCH /bookings/{bookingId}
```

**Request Body:**
```json
{
  "status": "pending | accepted | on_the_way | in_progress | completed | cancelled"
}
```

---

### 6.3 Get Patient Bookings

```
GET /bookings/patient/{patientId}
```

---

### 6.4 Get Nurse Bookings

```
GET /bookings/nurse/{nurseId}
```

---

## 7. Reviews APIs

### 7.1 Create Review

```
POST /reviews
```

**Request Body:**
```json
{
  "patientId": "string",
  "nurseId": "string",
  "bookingId": "string",
  "rating": 5,
  "comment": "string"
}
```

---

### 7.2 Get Nurse Reviews

```
GET /reviews/nurse/{nurseId}
```

---

## 8. Notifications APIs

### 8.1 Get Notifications

```
GET /notifications/{userId}
```

---

### 8.2 Mark Notification as Read

```
PATCH /notifications/{notificationId}
```

**Request Body:**
```json
{
  "isRead": true
}
```

---

## 9. Services APIs

### 9.1 Get Services List

```
GET /services
```

---

## 10. Error Handling

All errors follow a unified response format:

```json
{
  "success": false,
  "message": "Error description",
  "code": 400
}
```

---

## 11. Status Codes

| Code | Meaning      |
|------|--------------|
| 200  | Success      |
| 201  | Created      |
| 400  | Bad Request  |
| 401  | Unauthorized |
| 403  | Forbidden    |
| 404  | Not Found    |
| 500  | Server Error |

---

## 12. Notes

> - Firebase is used as the backend service.
> - This API is a **logical abstraction** — not a real HTTP server.
> - The **Repository Layer** hides implementation details from the UI/BLoC layers.
> - Designed for **scalability** and easy future migration to a custom backend.
