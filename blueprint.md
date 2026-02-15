# Project Blueprint: রক্তদান - কালীপুর তারুণ্যের শক্তি ফাউন্ডেশন

## Overview

This document outlines the plan for developing a comprehensive mobile application suite (Android & iOS) and an admin panel for the "রক্তদান - কালীপুর তারুণ্যের শক্তি ফাউন্ডেশন" project. The goal is to expand the existing web platform into a full-fledged mobile and administrative solution.

## Existing Features (from Web)

*   **Hero Section:** "এক বন্ধুর রক্ত, অন্য বন্ধুর জীবন" (One friend's blood, another friend's life).
*   **Donor Registration:** A form for users to register as blood donors.
*   **Emergency Blood Request:** A section for users to make emergency calls for blood.
*   **Organization:** কালীপুর তারুণ্যের শক্তি ফাউন্ডেশন (Kalipur Tarunyer Shakti Foundation).

## Plan for Mobile Apps (Android & iOS) using Flutter

A single Flutter codebase will be used to build both Android and iOS applications.

### Core Features:

*   **Splash Screen:**
    *   A new splash screen (`lib/screens/splash_screen.dart`) is created to improve the app's startup experience.
    *   It displays the app's logo and name for 3 seconds before navigating to the home screen.
    *   This addresses the "Too much work on its main thread" issue by providing a loading screen.
*   **Home Screen:**
    *   **New Design:** A visually appealing home screen with a gradient background, an inspiring quote, and well-designed buttons.
    *   Display a welcome message and a summary of activities.
    *   Prominently feature "রক্তদাতা হোন" (Become a Donor) and "জরুরি রক্ত প্রয়োজন?" (Emergency Blood Needed?) buttons.
    *   Show a list of recent blood requests.
*   **Donor Registration:**
    *   **New Screen:** A new, comprehensive registration screen (`lib/screens/registration_screen.dart`) has been created.
    *   A comprehensive form to collect donor information (Name, Blood Group, Contact, Location, etc.).
*   **Find Donors:**
    *   A searchable and filterable list of registered blood donors.
    *   Filter by blood group and location.
    *   Donor profiles with contact information (visible only to registered users).
*   **Blood Requests:**
    *   A form to create a new blood request (Patient details, Blood Group, Hospital, Contact Person).
    *   A screen listing all active blood requests.
*   **User Profile:**
    *   Allow users to view and edit their profile information.
    *   Donors can manage their availability status.
*   **Authentication:**
    *   User registration and login with phone number or email.
*   **Navigation:**
    *   Use a bottom navigation bar for easy access to Home, Find Donors, Blood Requests, and Profile.

### Technical Implementation:

*   **Framework:** Flutter
*   **State Management:** Provider
*   **Routing:** go_router
*   **UI:** Material Design 3, with a theme that matches the website's branding.
*   **Backend:** Firebase (Firestore for database, Authentication for users, Cloud Messaging for notifications).

## Plan for Admin Panel

A web-based admin panel for managing the entire platform.

### Core Features:

*   **Dashboard:** An overview of key statistics (Total Users, Total Donors, Active Requests, etc.).
*   **User Management:**
    *   View, edit, and delete user profiles.
    *   Approve or reject new donor registrations.
*   **Blood Request Management:**
    *   View and manage all blood requests.
    *   Mark requests as fulfilled or closed.
*   **Notifications:**
    *   Send targeted push notifications to donors based on blood group and location for new requests.
*   **Content Management:**
    *   Ability to update informational content within the app.

## Development Steps

1.  **Setup Flutter Project:** Initialize the Flutter project and configure it for Android and iOS.
2.  **Create `blueprint.md`:** Create and maintain this document.
3.  **Add Dependencies:** Add `go_router`, `provider`, `firebase_core`, `cloud_firestore`, `firebase_auth`, etc.
4.  **Implement Splash Screen:** Create a custom splash screen to improve startup experience.
5.  **Implement UI:**
    *   Create the main screens (Home, Registration, Donor List, etc.).
    *   Develop a consistent theme and style.
6.  **Integrate Firebase:**
    *   Set up a Firebase project.
    *   Configure Firestore database rules.
    *   Implement user authentication.
7.  **Develop Admin Panel:**
    *   Create a separate web project for the admin panel.
    *   Connect it to the same Firebase backend.
8.  **Testing:**
    *   Write unit and widget tests for the Flutter app.
    *   Perform end-to-end testing of the entire system.
9.  **Deployment:**
    *   Deploy the Flutter app to the Google Play Store and Apple App Store.
    *   Deploy the admin panel using Firebase Hosting.

This blueprint will be updated as the project progresses.
