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
│   └── widgets/         # Reusable widgets (AppTextButton, AppTextFormField)
└── features/            # Feature modules
    ├── onboarding/      # Onboarding screen & widgets (AppLogoAndName, DoctorImageAndText)
    ├── login/           # Login screen feature & UI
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

| Screen 1: Splash | Screen 2: Onboarding | Screen 3: Login |
| :---: | :---: | :---: |
| <img src="screenshots/screen1.png" width="220" alt="Screen 1 - Native Splash"/> | <img src="screenshots/screen2.png" width="220" alt="Screen 2 - Onboarding"/> | <img src="screenshots/screen3.png" width="220" alt="Screen 3 - Login"/> |

### 🚀 Key Features & Progress Updates:
* **Native Launch Splash Screen:** Configured native launch screens using `flutter_native_splash` (`flutter_native_splash.yaml`) for Android 12+ and iOS.
* **Onboarding Feature:** Interactive onboarding flow featuring `AppLogoAndName`, `DoctorImageAndText` with white gradient overlay, descriptive summary text, and primary `AppTextButton` navigating to the Login screen.
* **Login Feature & UI Components:** Built the `LoginScreen` layout with welcome header, subtitle, email input field, password field with `isObscureText` and visibility suffix icon (`IconButton`), and styled `AppTextButton` (`width: 327.w`, `borderRadius: 16.r`).
* **Reusable Core UI Components:** Created `AppTextFormField` (supporting validation, controllers, custom borders, suffix icons & obscure text) and `AppTextButton`.
* **Centralized Routing & Refactored Theming:** Clean typography tokens in `TextStyles`, comprehensive color palette in `AppColors`, and navigation helpers via context extensions.
