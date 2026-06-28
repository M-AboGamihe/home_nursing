# HomeNursing - Software Design Document

## 1. Introduction

CareConnect is a mobile application designed to connect patients who need home healthcare services with qualified nurses nearby. The system enables real-time matching, booking, and management of home nursing services in an efficient and user-friendly way.

---

## 2. Problem Statement

Many patients require medical care at home such as injections, wound dressing, elderly care, and post-surgery assistance. However, finding qualified nurses quickly and reliably is difficult.

CareConnect solves this problem by providing a platform where patients can discover nearby nurses and request services instantly.

---

## 3. Objectives

- Provide fast access to home nursing services.
- Enable real-time nurse-patient matching.
- Ensure reliable booking and tracking system.
- Improve accessibility to healthcare services.
- Build a scalable and maintainable mobile system.

---

## 4. Target Users

### 4.1 Patient
A user who needs home healthcare services.

### 4.2 Nurse
A certified medical professional offering home care services.

---

## 5. Core Features

- Authentication system (Login/Register)
- Role-based access (Patient / Nurse)
- Location-based nurse discovery
- Booking system
- Real-time request status tracking
- Nurse availability management
- Rating and review system
- Notification system

---

## 6. MVP Scope

The Minimum Viable Product includes:

### Patient Side:
- Register/Login
- View nearby nurses
- Send booking request
- Track request status
- Rate nurse

### Nurse Side:
- Register/Login
- Set availability
- Receive requests
- Accept/Reject requests
- Update service status

---

## 7. Future Scope

- Online payments
- Chat between nurse and patient
- Video consultation
- Admin dashboard
- AI-based nurse recommendation
- Medical records storage

---

## 8. Tech Stack

### Mobile App:
- Flutter
- Dart
- BLoC (State Management)
- Clean Architecture

### Backend:
- Firebase (Auth, Firestore, Storage, FCM)

### Location Services:
- Google Maps API
- Geolocator

---

## 9. System Overview

The system is divided into two main modules:

- Patient Module
- Nurse Module

Both modules interact with a shared backend (Firebase) through a structured repository layer following Clean Architecture principles.

---

## 10. Design Principles

- Separation of concerns
- Single Responsibility Principle (SRP)
- Scalable feature-based architecture
- Maintainable and testable code structure
- Dependency inversion via repository pattern

---

## 11. Success Criteria

The project is considered successful when:

- A patient can successfully request a nurse.
- A nurse can receive and respond to requests.
- Location-based matching works correctly.
- The system maintains clean architecture structure.
- Code is modular and scalable.

---