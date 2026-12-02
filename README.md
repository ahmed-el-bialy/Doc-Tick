# Doc Tick - Doctor & Clinic Appointment Booking App

A modern Flutter application designed for booking appointments with doctors and clinics easily and efficiently.

## 📁 Project Architecture & Structure

The project follows a clean, feature-first and modular architecture:

```text
lib/
├── core/
│   ├── di/              # Dependency Injection (GetIt)
│   ├── helpers/         # Helper utilities & constants
│   ├── networking/      # API networking configuration (Dio & Retrofit)
│   ├── routing/         # App routing (AppRouter, RouteNames, etc.)
│   ├── theming/         # App styling (Colors, TextStyles, TextWeights, Spacing)
│   └── widgets/         # Reusable shared global widgets
└── features/            # Feature modules (e.g., home)
    └── home/
        ├── data/        # Models & repositories for home feature
        ├── logic/       # State management / BLoC / Cubit
        └── ui/          # UI screens & feature widgets
```

## 🛠️ Tech Stack & Dependencies

- **State Management:** `flutter_bloc`
- **Networking:** `dio`, `retrofit`, `pretty_dio_logger`
- **Dependency Injection:** `get_it`
- **Data Models & Immutability:** `freezed`, `json_serializable`
- **Responsive UI:** `flutter_screenutil`, `flutter_svg`
- **Localization:** `easy_localization`, `intl`
- **Splash Screen:** `flutter_native_splash`

## 📸 Latest Updates & Screenshots

### Update: Architecture Setup & Home Feature Foundation
* **Date:** Recent Update
* **Description:** Initialized core architecture (Routing, Theming, Networking, DI) and structured the Home feature module.

![Screen 1](screenshots/screen1.png)
