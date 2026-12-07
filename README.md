# Doc Tick - Doctor & Clinic Appointment Booking App

A modern, scalable Flutter application designed for booking appointments with doctors and clinics easily and efficiently.

## 📁 Project Architecture & Structure

The project follows a clean, feature-first and modular architecture:

```text
lib/
├── core/
│   ├── di/              # Dependency Injection (GetIt)
│   ├── helpers/         # Helper utilities & extensions (Navigation extensions)
│   ├── networking/      # API networking configuration (Dio & Retrofit)
│   ├── routing/         # App routing (AppRouter, RouteNames)
│   ├── theming/         # App styling (AppColors, AppSpacing, TextStyles, TextWeights)
│   └── widgets/         # Reusable core widgets (AppTextButton, AppTextFormField)
└── features/            # Feature modules
    ├── onboarding/      # Onboarding flow (AppLogoAndName, DoctorImageAndText)
    ├── login/           # Login screen & widgets (SocialAuthRow, TermsText, SignUpSuggestion)
    └── home/            # Home feature module (Data, Logic, UI)
```

## 🛠️ Tech Stack & Dependencies

- **State Management:** `flutter_bloc`
- **Networking:** `dio`, `retrofit`, `pretty_dio_logger`
- **Dependency Injection:** `get_it`
- **Data Models & Immutability:** `freezed`, `json_serializable`
- **Responsive UI:** `flutter_screenutil`, `flutter_svg`
- **Localization:** `easy_localization`, `intl`
- **Native Launch Splash:** `flutter_native_splash`

## 🎨 Assets Overview

- **SVG Vector Assets (`assets/svgs/`):**
  - `logo.svg` (App Logo)
  - `background_logo.svg` (Onboarding Background Watermark)
- **Image Assets (`assets/images/`):**
  - `app_icon.png` (App Icon & Splash)
  - `doctor_image.png` (Doctor Onboarding Banner)
  - `google_logo.png`, `facebook_logo.png`, `apple_logo.png` (Social Authentication Logos)

## 📸 Screenshots & App Flow

| Screen 1: Splash | Screen 2: Onboarding | Screen 3: Login |
| :---: | :---: | :---: |
| <img src="screenshots/screen1.png" width="220" alt="Screen 1 - Native Splash"/> | <img src="screenshots/screen2.png" width="220" alt="Screen 2 - Onboarding"/> | <img src="screenshots/screen3.png" width="220" alt="Screen 3 - Login"/> |

### 🚀 Detailed Feature Summary:

1. **Native Launch Splash Screen:**
   - Integrated native splash launch screen using `flutter_native_splash` (`flutter_native_splash.yaml`) supporting Android 12+ and iOS.
   - Smooth transition directly to the Onboarding initial route.

2. **Onboarding Screen:**
   - Brand logo header (`AppLogoAndName`).
   - Doctor image banner (`DoctorImageAndText`) featuring background logo watermark and white gradient overlay (`foregroundDecoration`).
   - Descriptive summary text and primary `AppTextButton` navigating seamlessly to the Login screen via `context.pushNamed(RouteNames.loginScreen)`.

3. **Login Screen & Authentication Flow:**
   - Welcome header and subtitle.
   - Interactive `AppTextFormField` for Email Address and Password with a stateful visibility toggle (`secure` state switching between `visibility_outlined` and `visibility_off_outlined`).
   - **"Forget password?"** action link.
   - Primary `AppTextButton` for login.
   - "Or Login with" divider section.
   - **Social Authentication Row (`SocialAuthRow`)**: Circular Google, Facebook, and Apple login buttons.
   - **Terms & Privacy Disclaimer (`TermsText`)**: Dedicated widget displaying agreement ("By logging, you agree to our Terms & Conditions and PrivacyPolicy").
   - **Sign Up Navigation Link (`SignUpSuggestion`)**: Dedicated widget prompting ("Don't have an account? Sign Up").

4. **Core UI System & Global ThemeData:**
   - **`AppTextFormField`**: Custom form input with configurable borders, hint text styles, suffix icons, background colors, controllers, validation, and custom `cursorColor` (defaulting to `AppColors.mainBlue`).
   - **`AppTextButton`**: Custom primary button with configurable width, height, responsive `borderRadius` (`.r`), and text styles.
   - **Global Theme (`main.dart`)**: Configured `ThemeData` with `primaryColor: AppColors.mainBlue`, `dividerColor: AppColors.lightGrey`, and `scaffoldBackgroundColor: Colors.white`.
   - **Design Tokens**: `AppColors` (static const color palette), `TextStyles` (standardized typography getters), and `AppSpacing` (ScreenUtil responsive spacing utilities).
