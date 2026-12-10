# Doc Tick - Doctor & Clinic Appointment Booking App

A modern, scalable Flutter application designed for booking appointments with doctors and clinics easily and efficiently.

## 📁 Project Architecture & Structure

The project follows a clean, feature-first and modular architecture:

```text
lib/
├── core/
│   ├── di/              # Dependency Injection setup (GetIt service locator)
│   ├── helpers/         # AppRegex, Validators, Navigation extensions
│   ├── networking/      # Retrofit API client, DioFactory, ApiResult, Error Handler
│   ├── routing/         # App routing (AppRouter, RouteNames)
│   ├── theming/         # App styling (AppColors, AppSpacing, TextStyles, TextWeights)
│   └── widgets/         # Reusable widgets (AppTextButton, AppTextFormField, PasswordValidations)
└── features/            # Feature modules
    ├── onboarding/      # Onboarding flow (AppLogoAndName, DoctorImageAndText)
    ├── login/           # Login feature module
    │   ├── data/        # Repositories & Models (LoginRequestBody, LoginResponse)
    │   ├── logic/       # State Management (LoginCubit, LoginState)
    │   └── ui/          # Screens & Widgets (LoginBlocListener, EmailAndPassword, SocialAuthRow, TermsText, SignUpSuggestion)
    └── home/            # Home feature module (HomeScreen, Data, Logic, UI)
```

## 🛠️ Tech Stack & Dependencies

- **State Management:** `flutter_bloc`
- **Networking:** `dio`, `retrofit`, `pretty_dio_logger`
- **Dependency Injection:** `get_it`
- **Data Models & Code Generation:** `freezed`, `json_serializable`, `json_annotation`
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

3. **Complete Login Feature & BLoC Listener:**
   - **Form Validation & State Management:** Powered by `LoginCubit` and `LoginState` with form validation (`validateThenDoLogin()`) connected to `LoginRepo` and Retrofit `ApiServices`.
   - **BLoC State Handling (`LoginBlocListener`)**: Listens to loading (shows dialog), success (navigates to `HomeScreen`), and failure states (shows error dialog).
   - **Interactive Form (`EmailAndPassword`)**: `AppTextFormField` inputs for Email & Password with `ValueListenableBuilder` listening to `passwordController`.
   - **Real-Time Password Validation (`PasswordValidations`)**: Live visual feedback indicators verifying password criteria via `AppRegex` (min length, uppercase, lowercase, number, special char).
   - **"Forget password?"** action link.
   - **Social Authentication Row (`SocialAuthRow`)**: Circular Google, Facebook, and Apple login buttons.
   - **Terms & Privacy Disclaimer (`TermsText`)**: Dedicated widget displaying agreement disclaimer.
   - **Sign Up Navigation Link (`SignUpSuggestion`)**: Dedicated widget prompting for registration.

4. **Core UI System & Typography Standardization:**
   - **Unified `TextStyles`**: Clean, standardized typography getters handling all font size & weight variations with fallback compatibility.
   - **`AppTextFormField`**: Custom form input with configurable borders, hint text styles, suffix icons, background colors, controllers, validation, and custom `cursorColor`.
   - **`AppTextButton`**: Custom primary button with configurable width, height, responsive `borderRadius` (`.r`), and text styles.
   - **Service Locator (GetIt)**: `dependency_injection.dart` registering singletons for `Dio`, `ApiServices`, `LoginRepo`, and `LoginCubit`.
