# WeatherWise

WeatherWise is a Flutter weather app created for the final project requirements.

## What the project uses

- Responsive UI: `LayoutBuilder` on the Home screen and `MediaQuery` on the Auth screen.
- State management: `flutter_bloc` with Cubit classes.
- Architecture: Clean Architecture style: `data`, `domain`, and `presentation` layers.
- API/data retrieval: Dio is used to call the public Open-Meteo API. No weather API key is required.
- Animations:
  - Implicit animation: `AnimatedContainer`, `TweenAnimationBuilder`.
  - Explicit animation: `AnimationController`, `FadeTransition`, `SlideTransition`.
  - Lottie animation: files inside `assets/lottie/`.
- Firebase:
  - If Firebase is configured, the app uses Firebase Authentication and Firestore.
  - If Firebase is not configured yet, the app automatically runs in demo mode with in-memory auth/cities so you can still test the UI and API.

## How to run

If the project folder is missing platform files like `android/app/build.gradle`, `web/index.html`, or `windows/`, first regenerate them:

```powershell
flutter create .
```

Then run:

```powershell
flutter pub get
flutter run -d chrome
```

For phone/emulator:

```powershell
flutter pub get
flutter run
```

## Firebase setup for real database/auth

Demo mode is enough to test the project. For real Firebase, run:

```powershell
dart pub global activate flutterfire_cli
flutterfire configure
```

Then enable Email/Password Authentication in Firebase Console and create/enable Cloud Firestore.
