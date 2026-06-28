# HomeNursing - User Flow

## 1. Overview

This document describes the complete user journey for both Patient and Nurse roles in the CareConnect application.

The goal is to define how users navigate through the system step by step.

---

## 2. Patient User Flow

### 2.1 First Time Entry

Splash Screen  
→ Onboarding  
→ Choose Role (Patient)  
→ Register / Login  
→ Home Screen

---

### 2.2 Main Patient Flow

Home Screen  
→ View Nearby Nurses  
→ Select Nurse  
→ Nurse Profile Details  
→ Select Service Type  
→ Create Booking Request  
→ Waiting for Response

---

### 2.3 Booking Lifecycle

Waiting (Pending)  
→ Nurse Accepts Request  
→ Nurse On The Way  
→ Service Started  
→ Service Completed  
→ Rate Nurse  
→ Booking History Updated

---

### 2.4 Patient Navigation Flow

Home  
→ Search / Map  
→ Nurse Details  
→ Booking Page  
→ Booking Status Page  
→ Profile  
→ History

---

## 3. Nurse User Flow

### 3.1 First Time Entry

Splash Screen  
→ Onboarding  
→ Choose Role (Nurse)  
→ Register / Login  
→ Nurse Dashboard

---

### 3.2 Nurse Main Flow

Dashboard  
→ View Incoming Requests  
→ Open Request Details  
→ Accept / Reject Request  
→ Navigate to Patient Location  
→ Start Service  
→ Complete Service

---

### 3.3 Availability Flow

Dashboard  
→ Toggle Availability (Online / Offline)  
→ System updates visibility in search results

---

## 4. Booking Flow (System-Level)

```text id="booking_flow"
Patient Creates Request
        ↓
System Finds Nearby Nurses
        ↓
Request Sent to Nearest Available Nurse
        ↓
Nurse Accepts or Rejects
        ↓
If Accepted → Booking Activated
        ↓
Service In Progress
        ↓
Service Completed
        ↓
Rating & Feedback