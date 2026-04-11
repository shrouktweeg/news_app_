#  News App

A Flutter news application developed as part of a learning course.  
The app focuses on practicing API integration, search functionality, state management, localization, and clean UI design.

---

##  About the Project

This project was built while taking a Flutter course to apply real-world concepts such as:
- Fetching data from APIs
- Handling different types of data (general & category-based)
- Implementing search functionality
- Managing app state using Cubit
- Supporting multiple languages (English & Arabic)

---

##  Features

-  Fetch News from API
    - General news headlines
    - Category-specific news (e.g., travel, technology, business)

-  Search Functionality
    - Search for news articles easily

-  State Management
    - Implemented using Cubit (Bloc) for better scalability and clean architecture

-  Localization
    - Supports English 🇺🇸 and Arabic 🇪🇬
    - Language switching using Easy Localization

-  News Details Screen
    - Display article image, title, and description

---

##  Technologies Used

- Flutter
- Dio (for API requests)
- Easy Localization (for multi-language support)
- Cubit (Bloc State Management)
- REST API

---

##  Project Structure

lib/  
│  
├── core/  
│   ├── styling/  
│   ├── widgets/  
│   ├── constants/  
│   ├── navigation/  
│   ├── networking/  
│  
├── features/  
│   ├── home_screen/  
│   │   ├── cubit/  
│   │   ├── models/  
│   │   ├── widgets/  
│   │   ├── screens/  
│   │   └── repo/  
│   │  
│   ├── search_screen/  
│       ├── cubit/  
│       ├── widgets/  
│       └── repo/  
│  
└── main.dart

---

##  Getting Started

1. Clone the repository:
```bash
git clone https://github.com/shrouktweeg/news_app