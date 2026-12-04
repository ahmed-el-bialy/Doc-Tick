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
│   └── widgets/         # Reusable widgets (AppTextButton)
└── features/            # Feature modules
    ├── onboarding/      # Onboarding screen, logo, doctor image & text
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

### Update: Complete Onboarding Screen & Reusable Widgets
* **Date:** Current Progress
* **Description:** Added reusable `AppTextButton` widget, expanded `AppColors` and `TextStyles`, completed the Onboarding screen layout with descriptive text and "Get Started" button navigating to the Login screen via navigation extensions.

![Screen 1](screenshots/screen1.png)
