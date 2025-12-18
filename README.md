# Stuffbi Watch App

Stuffbi Watch is a standalone Apple Watch (watchOS) application for viewing Stuffbi personal inventory bundles and items directly from the wrist. The app communicates directly with the Stuffbi backend API, without requiring a companion iPhone app.

## 🚀 Features

### 🔐 Secure Authentication

- Login using email & password
- JWT (accessToken) based authentication
- Token stored securely on-device

### 📁 Bundles View

- View all inventory bundles
- Titles and subtitles displayed clearly
- Fast navigation optimized for watchOS

### 🧾 Items View

- View items inside a selected bundle
- Item name and subtitle support
- Empty-state handling

### 📡 Direct Backend Communication

- No companion iPhone app
- Calls REST API endpoints directly from watchOS

## 🧱 Architecture Overview

```
SwiftUI (watchOS)
    ↓
WatchAPI (Networking)
    ↓
Stuffbi Backend (REST API)
    ├── /auth/login
    ├── /bundles
    └── /items?bundle_id={id}
```

## 🔐 Authentication Flow

1. User logs in using email & password
2. Backend returns:

```json
{
  "accessToken": "...",
  "user": {
    "id": 1,
    "email": "admin@gmail.com",
    "role": "admin"
  }
}
```

3. accessToken is stored locally
4. All subsequent API calls include: `Authorization: Bearer <accessToken>`

## 🛠 Tech Stack

| Layer            | Technology                 |
| ---------------- | -------------------------- |
| Platform         | watchOS                    |
| UI               | SwiftUI                    |
| Networking       | URLSession                 |
| State Management | Combine (ObservableObject) |
| Auth             | JWT (Bearer Token)         |
| Storage          | UserDefaults               |
| Backend          | Stuffbi REST API           |
| Deployment       | TestFlight                 |

## 📂 Project Structure

```
StuffbiWatch
├── Models            
├── Views                
├── API               
├── Auth          
└── Assets.xcassets
     ├── AppIcon
     └── AccentColor
```


## ▶️ How to Run

### Prerequisites

- macOS with Xcode
- Apple Watch (physical device)
- Apple Developer account (for TestFlight)

### Steps

1. Clone the repository:

```bash
git clone https://github.com/your-username/stuffbi-watch.git
```

2. Open the project in Xcode
3. Select Watch App target
4. Run on a real Apple Watch
5. Login with valid credentials

## 🧪 Testing & Distribution

- ✅ Internal testing via TestFlight
- ❌ Simulator not supported for TestFlight
- ⚠️ watchOS does not support custom splash screens

## 🧠 Known Warnings

**CoreUI: CUIThemeStore: No theme registered with id=0**

- This is a known watchOS system log
- Does not affect functionality
- Safe to ignore

## 📄 License

This project is developed for academic and educational purposes. You may reuse or modify the code with proper attribution.

## 👨‍💻 Author

**Sanjula Gathsara**  
Undergraduate | University of Moratuwa 
Project: Stuffbi – Personal Inventory Management System

## ⭐ Acknowledgements

- Apple Developer Documentation
- SwiftUI & watchOS Human Interface Guidelines
- Stuffbi Backend API
