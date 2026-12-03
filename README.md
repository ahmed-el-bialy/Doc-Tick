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
    ├── onboarding/      # Onboarding screen & widgets (AppLogoAndName, DoctorImageAndText)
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

### Update: Doctor Image & Text Widget in Onboarding
* **Date:** Current Progress
* **Description:** Implemented `DoctorImageAndText` widget in Onboarding featuring a background SVG logo, doctor image with white gradient overlay, and "Best Doctor Appointment App" title styled with `font35MainBlueBold`.

![Screen 1](screenshots/screen1.png)
