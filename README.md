#  News App

A Flutter news application developed as part of a learning course.  
The app focuses on practicing API integration, search functionality, localization, and clean UI design.

---

##  About the Project

This project was built while taking a Flutter course to apply real-world concepts such as:
- Fetching data from APIs
- Handling different types of data (general & category-based)
- Implementing search functionality
- Supporting multiple languages (English & Arabic)

---

##  Features

-  Fetch News from API  
  - General news headlines  
  - Category-specific news (e.g., travel, technology, business)  

-  Search Functionality  
  - Search for news articles easily  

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
│   └── home_screen/
│       ├── models/
│       ├── widgets/
│       └── screens/
│       ├── home_api_services/
│   └── search_screen/
│       ├── widgets/
│       ├── search_api_services/
│
└── main.dart

---

##  Getting Started

1. Clone the repository:
git clone https://github.com/shrouktweeg/news_app

2. Install dependencies:
flutter pub get

3. Run the app:
flutter run

---

##  API Integration

The app uses a news API to fetch:
- Top headlines  
- Category-based articles  
- Search results  

⚠️ Add your API key before running the app.

---

##  Localization

Supported languages:
- English (en)  
- Arabic (ar)  

Users can switch between languages in app easily.

---

##  What I Learned

- Working with APIs using Dio  
- Parsing JSON and building models  
- Implementing search functionality  
- Adding localization (EN / AR)  
- Structuring a Flutter project  

---

##  Future Improvements

- Add favorites/bookmark feature  
- Improve UI/UX  
- Add dark mode  
- Offline caching  

---

##  Note

This project is part of a learning journey and was built while following a Flutter course.

---
