# Doc Tick - Doctor & Clinic Appointment Booking App

A modern Flutter application designed for booking appointments with doctors and clinics easily and efficiently.

## 📁 Project Architecture & Structure

The project follows a clean, feature-first and modular architecture:

```text
lib/
├── core/
│   ├── di/              # Dependency Injection (GetIt)
│   ├── helpers/         # Helper utilities & constants (Navigation extensions)
│   ├── networking/      # API networking configuration (Dio & Retrofit)
│   ├── routing/         # App routing (AppRouter, RouteNames)
│   ├── theming/         # App styling (AppColors, AppSpacing, TextStyles, TextWeights)
│   └── widgets/         # Reusable shared global widgets
└── features/            # Feature modules
    ├── onboarding/      # Onboarding screen & widgets (AppLogoAndName)
    ├── login/           # Login screen feature
    └── home/            # Home feature module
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

### Update: Onboarding UI Refinements & Layout Adjustments
* **Date:** Current Progress
* **Description:** Refined `OnBoardingScreen` with vertical scrolling support, precise spacing (`100` vertical spacing), background logo SVG integration alongside `AppLogoAndName`, centralized theming (`TextStyles`, `TextWeights`, `AppColors`, `AppSpacing`), and routing setup (`AppRouter`, `RouteNames`).

![Screen 1](screenshots/screen1.png)
