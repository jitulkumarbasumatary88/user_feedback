# User Feedback Collection App

A Flutter application that allows an authenticated device owner to collect structured user feedback (with image/video attachments) offline and securely export it as a CSV file.

## Key Features
- **Authentication:** Google Sign-In via `firebase_auth` and `google_sign_in` (v7).
- **5-Screen Flow:** Google Sign-In → User Details → Bug Description → Attach Media → Thank You.
- **State Management:** `flutter_bloc` (`AuthBloc` & `FeedbackBloc`) separating UI from business logic.
- **Local Database & DI:** `drift` (SQLite) with a dedicated `DbService` layer, managed via `get_it`.
- **Scoped Storage & Security:** Media files and exported 5-column CSV (`Device Owner`, `User Details`, `Bug/Issue`, `User Device`, `Description and Media Links`) saved to Android `Downloads/UserFeedback/` using `media_store_plus`, gated by `local_auth` biometric authentication.
- **UI & Animations:** Minimal Mobbin-inspired UI with `PageRouteBuilder` transitions, `TweenAnimationBuilder`, and `AnimatedSwitcher`.

## Design Choices
- **Drift over raw SQL:** Compile-time type safety and auto-generated table models reduce runtime query bugs.
- **BLoC + `get_it`:** Keeps services (`AuthService`, `DbService`, `StorageService`) decoupled and lazily instantiated as singletons.

## Challenges Faced
- Adopting `google_sign_in` v7 (`initialize()` + `authenticate()`) and configuring Android SHA-1 fingerprints.
- Aligning Android `compileSdk = 36` in Gradle for `media_store_plus` and `image_picker` compatibility.

## Potential Improvements
- Add an in-app feedback history list before CSV export.
- Expand unit and widget test coverage for BLoCs and services.
