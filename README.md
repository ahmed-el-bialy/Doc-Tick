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
- **Native Splash:** `flutter_native_splash`

## 📸 Screenshots & App Flow

| Screen 1 | Screen 2 |
| :---: | :---: |
| <img src="screenshots/screen1.png" width="280" alt="Screen 1"/> | <img src="screenshots/screen2.png" width="280" alt="Screen 2"/> |

### 🚀 Key Features & Highlights:
* **Native Launch Splash Screen:** Configured using `flutter_native_splash` (`flutter_native_splash.yaml`) supporting Android 12+ and iOS native splash screens.
* **Onboarding Screen:** Interactive onboarding flow featuring `AppLogoAndName`, `DoctorImageAndText` with white gradient overlay, descriptive summary text, and primary `AppTextButton` navigating to `loginScreen`.
* **Centralized Routing & Theming:** Declarative routing via `AppRouter` & `RouteNames`, context navigation helpers, and unified design tokens (`AppColors`, `AppSpacing`, `TextStyles`, `TextWeights`).
