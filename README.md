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
    ├── splash/          # Splash screen (SplashScreen, SplashViewBody, SplashLogoAndTitle)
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

| Screen 1: Splash Screen | Screen 2: Onboarding Screen |
| :---: | :---: |
| <img src="screenshots/screen1.png" width="280" alt="Screen 1 - Splash Screen"/> | <img src="screenshots/screen2.png" width="280" alt="Screen 2 - Onboarding Screen"/> |

### 🚀 Recent Updates:
* **Splash Screen Feature:** Implemented `SplashScreen` as the initial route with an automated 3-second timer redirecting to the Onboarding screen, background assets (`splash_background.png`), app icon, and native launch configuration.
* **Onboarding Screen:** Complete layout featuring `AppLogoAndName`, `DoctorImageAndText` (with gradient overlay and title), descriptive summary, and `AppTextButton` navigating to `loginScreen`.
