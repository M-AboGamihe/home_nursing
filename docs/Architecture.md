# CareConnect - System Architecture

## 1. Overview

CareConnect follows a scalable and maintainable architecture designed for real-world production applications.

The architecture is based on:

- Feature-First Structure
- Clean Architecture Principles
- BLoC State Management
- Repository Pattern
- Dependency Injection

---

## 2. Architecture Style

The project follows:

Feature First + Clean Architecture

Each feature is independent and contains its own layers:

- Data Layer
- Domain Layer
- Presentation Layer

---

## 3. High-Level Architecture

UI (Flutter Widgets)
↓
Presentation Layer (BLoC / Cubit)
↓
Domain Layer (Use Cases)
↓
Data Layer (Repository Implementation)
↓
Data Sources (Firebase / APIs)


---

## 4. Feature-Based Structure

Each feature is self-contained:

features/
│
├── auth/
├── patient/
├── nurse/
├── booking/
├── location/
├── profile/


Each feature contains:

feature/
│
├── data/
├── domain/
├── presentation/


---

## 5. Data Layer

Responsible for:

- API calls
- Firebase operations
- Data models
- Data conversion

### Components:

- Models
- Data Sources
- Repository Implementation

---

## 6. Domain Layer

Responsible for business logic:

- Use Cases
- Entities
- Repository Interfaces

### Key Principle:
> Domain layer is independent of Flutter and Firebase.

---

## 7. Presentation Layer

Responsible for UI and state management:

- Pages (Screens)
- Widgets
- BLoC / Cubit

---

## 8. State Management

The project uses:

### BLoC Pattern

Responsibilities:

- Handle events
- Manage states
- Control UI logic

Example BLoCs:

- AuthBloc
- BookingBloc
- NurseBloc
- LocationBloc

---

## 9. Dependency Injection

We use GetIt for dependency injection.

### Purpose:

- Decouple classes
- Improve testability
- Manage dependencies globally

---

## 10. Repository Pattern

Each feature has:

- Abstract repository (Domain layer)
- Concrete implementation (Data layer)

Example:

AuthRepository (abstract)
↓
AuthRepositoryImpl



---

## 11. External Services

### Firebase Services:

- Firebase Authentication
- Firestore Database
- Firebase Storage
- Firebase Cloud Messaging

### Location Services:

- Geolocator
- Google Maps API

---

## 12. Design Principles

- Separation of Concerns
- Single Responsibility Principle
- Dependency Inversion
- Open/Closed Principle
- Scalability First Design

---

## 13. Error Handling Strategy

All errors are handled using:

- Failure classes
- Try/Catch wrappers
- Centralized error handler

---

## 14. Folder Responsibility Summary

| Layer | Responsibility |
|------|------|
| Presentation | UI + State Management |
| Domain | Business Logic |
| Data | External Data Handling |

---

## 15. Benefits of This Architecture

- Easy to scale
- Easy to test
- Easy to maintain
- Ready for production
- Team-friendly structure

---