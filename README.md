# 🛒 ShopSphere – Flutter E-Commerce App

A simple, scalable, and production-style Flutter e-commerce application built using **Clean Architecture principles**, featuring product listing, offline caching, wishlist, pagination, and dark mode support.

---
🚀 Tech Stack
Flutter 3.38.7
Dart 3.10.7
Provider (State Management)
Hive (Local Storage)
Dio (Networking)
Connectivity Plus
ScreenUtil (Responsive UI)

📦 Installation & Setup
1 : Clone Repository
- git clone https://github.com/your-username/shopsphere.git
-  cd shopsphere
2 : Install Dependencies
- flutter pub get
3 : Run App
- flutter run

## 🚀 Features

### 🔐 Authentication
- Dummy login system
- Persistent login using SharedPreferences
- Auto redirect on app restart (Splash logic)

---

### 📦 Product Module
- Product listing from API
- Product detail screen
- Clean product card UI
- Smooth grid layout

---

### 🔍 Search Functionality
- Local search (no unnecessary API calls)
- Search by product title and category

---

### 📄 Pagination
- Scroll-based pagination
- Efficient API loading (limit & skip strategy)
- Prevents unnecessary API calls

---

### 🔄 Pull to Refresh
- RefreshIndicator implemented
- Reloads latest product data

---

### ❤️ Wishlist System
- Add/remove favorites
- Persistent storage using Hive
- Badge count on UI

---

### 📴 Offline Support (Caching)
- Hive-based local database
- Products cached after API fetch
- Automatic fallback when internet is unavailable
- Offline mode UI handling

---

### 🌙 Dark Mode Support
- Light / Dark / System theme
- Persisted theme using SharedPreferences
- Dynamic UI adaptation

---

## 🏗️ Architecture

This project follows a **Feature-Based Clean Architecture approach**:
