# Padelin Aja 

## 📖 Description

Padel has rapidly become one of the fastest-growing sports in Indonesia, attracting players of all ages and backgrounds. In recent years, the sport has seen a surge of popularity in major cities across Java, especially within the Jabodetabek area (Jakarta, Bogor, Depok, Tangerang, and Bekasi). Despite this growing enthusiasm, there remains a lack of centralized information for players who want to find venues, join matches, or connect with the local padel community.

Padelin Aja is developed to address this challenge. It is a community-driven platform designed to serve as an integrated hub for padel enthusiasts in Indonesia. The system consists of two major components:
1. A Django-based web platform, which acts as the main backend and administrative interface.
2. A Flutter-based mobile application, designed to bring the platform closer to users by offering a seamless mobile experience.

Together, these components deliver a comprehensive ecosystem for players, organizers, and venue owners.

From a technical perspective, Padelin Aja uses the Django Framework with the Model–View–Template (MVT) architecture on the backend. Each module is built as an independent component, allowing scalable and organized development. Django handles data processing, API endpoints, authentication, and administrator-level content management.

To support mobile users, Padelin Aja also includes a dedicated mobile app built using Flutter.
The Flutter application communicates with the Django backend through RESTful APIs, enabling:
- Real-time data retrieval (venues, events, articles)
- User authentication and profile management
- Interactive community features such as comments, likes, or event participation

Flutter ensures a fast, responsive, and cross-platform experience on both Android and iOS, making the app highly accessible to padel players on the go.

---

## 🔗 Integration Flow With Web Service

A key component of this project is the integration between the Flutter mobile app and the Django web application created during the Mid-Semester Project. This connection is achieved through a standardized Web Service Integration Flow, which includes:

**1. RESTful API Endpoints**
The Django backend exposes REST API endpoints (using Django REST Framework or custom JSON views) for:
- Venue data
- Event listings
- Article content
- User authentication (login, register, token/Session based)
- Commenting and community interactions
- Profile management

**2. Mobile App Consumption**
The Flutter application communicates with the Django backend by:
- Sending HTTP requests (GET, POST, PUT, DELETE)
- Handling JSON responses
- Managing authentication tokens (JWT or session-based)
- Displaying synced data in real-time

**3. Data Synchronization**
All data displayed in the mobile app is sourced directly from the web application database via API calls. This ensures:
- Consistent content across web and mobile
- Instant updates when admins create or modify data in Django
- Unified user account and login system

**4. Security and Access Control**
- Authentication tokens protect user accounts and profiles
- Authorization ensures only permitted roles can modify certain resources
- HTTPS implementation (if deployed) protects data transmission

**5. Error Handling & Fallbacks**
Both platforms implement:
- Helpful error messages
- Retry logic for unstable connections
- Input checks on both the app and the server to prevent invalid data from being submitted

---

## 👥 Group Members
- Member 1 – Davin Muhammad Hijran (2406365244)
- Member 2 – Bagas Zharif Prasetyo (2406453423)
- Member 3 – Roben Joseph Buce Tambayong (2406453594)
- Member 4 – Herdayani Elision Sitio (2406365313) 
- Member 5 – Radithya Naufal Mulia (2406365225)

---

## 🧩 Modules
Each group member is responsible for one module:

1. **Venues Page**  (Roben)
   - Model: Venue (name, city, address, contact, website/socials).  
   - Features: List + filter by city, search by name.   

2. **User Profile Page, Log-In Page, & Sign-Up Page (Authentication)**  (Bagas)
   - User registration/login system.  
   - Profile page with saved/bookmarked venues.  

3. **Blog Page**  (Davin)
   - Model: Article (title, content, cateory, author, date).  
   - Features: Article listing + detail page.

4. **Homepage, Comments & Community Interaction**  (Elision)
   - AJAX-based commenting system for venues.  

5. **Events Page**  (Radith)
   - Model: Event (name, date, location, description).  
   - Features: Show upcoming padel events in Java island.  

---

## 👥 User Roles
- **Guest**: Can comment and give rating on venues.
- **Owner/Author**: Can add/edit/delete own venues, add/edit/delete own articles, and add/edit/delete own fun match.
- **Admin**: Can add/edit/delete all venues, add/edit/delete all articles, add/edit/delete tournament, and moderate content.  

---

## 🎨 Design Framework
- **Figma Design Link**: *https://www.figma.com/design/xFBIqDvxI7vpdOzg797Bpq/PadelinAja?node-id=0-1&t=mNJyioSrtGSJRorF-1*

---


## Build Status
[![Build Status](https://app.bitrise.io/app/5c9e39e0-99c7-4bef-9452-6baad5c3a7ae/status.svg?token=2N_JXA8Y2F8DTbJixnn33g&branch=main)](https://app.bitrise.io/app/5c9e39e0-99c7-4bef-9452-6baad5c3a7ae)

## Link
https://app.bitrise.io/app/5c9e39e0-99c7-4bef-9452-6baad5c3a7ae/installable-artifacts/9c24a0389d89269f/public-install-page/f07a767134d5957d9d56d13d0b799a01
