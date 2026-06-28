# CareConnect - Database Design

## 1. Overview

This document defines the database structure for CareConnect application.

The system uses Firebase Firestore as the primary database.

The design is optimized for:
- Fast queries
- Scalability
- Real-time updates

---

## 2. Database Type

- NoSQL (Firebase Firestore)
- Document-based structure
- Real-time synchronization

---

## 3. Collections Overview

users/
nurses/
bookings/
reviews/
notifications/
services/


---

## 4. Users Collection

### Path:    
 /////users/{userId}


### Structure:

```json id="users_schema"
{
  "id": "string",
  "name": "string",
  "email": "string",
  "phone": "string",
  "role": "patient | nurse",
  "image": "string",
  "createdAt": "timestamp",
  "location": {
    "latitude": 0.0,
    "longitude": 0.0
  }
}

## 5. Nurses Collection
### Path:    
 /////nurses/{nurseId}


### Structure:

{
  "id": "string",
  "userId": "string",
  "bio": "string",
  "specialization": "string",
  "experienceYears": 0,
  "rating": 0.0,
  "isAvailable": true,
  "pricePerHour": 0,
  "services": ["string"],
  "location": {
    "latitude": 0.0,
    "longitude": 0.0
  }
}



## 6. Bookings Collection
### Path:    
 /////bookings/{bookingId}


### Structure:

{
  "id": "string",
  "patientId": "string",
  "nurseId": "string",
  "serviceType": "string",
  "status": "pending | accepted | on_the_way | in_progress | completed | cancelled",
  "createdAt": "timestamp",
  "scheduledAt": "timestamp",
  "location": {
    "latitude": 0.0,
    "longitude": 0.0
  },
  "price": 0.0
}



## 7. Reviews Collection
### Path:    
 /////reviews/{reviewId}


### Structure:

{
  "id": "string",
  "patientId": "string",
  "nurseId": "string",
  "bookingId": "string",
  "rating": 1,
  "comment": "string",
  "createdAt": "timestamp"
}




## 8. Services Collection
### Path:    
 /////services/{serviceId}


### Structure:


{
  "id": "string",
  "name": "string",
  "description": "string",
  "basePrice": 0.0
}


## 9. Notifications Collection
### Path:    
 /////notifications/{notificationId}

### Structure:

{
  "id": "string",
  "userId": "string",
  "title": "string",
  "body": "string",
  "type": "booking | system | alert",
  "isRead": false,
  "createdAt": "timestamp"
}

## 10. Relationships

#User → Nurse
* One user can be a nurse (1:1 optional relationship)

#Patient → Booking
* One patient can have many bookings (1:N)

#Nurse → Booking
*One nurse can handle many bookings (1:N)

# Booking → Review
*One booking can have one review (1:1)



## 11. Query Strategy

#Get Nearby Nurses
* Filter: isAvailable == true
* Sort by distance (Geolocation calculation)

#Get Patient Bookings
* Filter by patientId

#Get Nurse Requests
* Filter by nurseId + status == pending

## 12. Performance Considerations

* Avoid deep nesting
* Use indexed fields for queries
* Store location separately for geo queries
* Denormalize where needed for speed


12. Security Rules (Concept)

* Users can only access their own data
* Nurses can only update their own profile
* Bookings can only be modified by involved parties
