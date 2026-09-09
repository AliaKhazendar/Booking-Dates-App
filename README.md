# Mawedy — Doctor Appointment Booking App 🩺

Mawedy is an Arabic, RTL-first Flutter student project for browsing doctors,
booking appointments, and managing appointments stored on the device.

## Features

- Browse and search doctors by name or specialty.
- View doctor profiles, clinics, ratings, and experience.
- Book one of the next available dates and select a time.
- View and cancel locally stored appointments.
- Register, sign in, and retain a device-local session.

## Technology

- Flutter and Dart
- SQLite through `sqflite` for appointments
- `SharedPreferences` for the local profile and session
- Salted PBKDF2 password verifiers through `cryptography`

## Important authentication limitation

Authentication in this project is an offline classroom demonstration. Accounts
exist only on the current device; there is no server, identity provider, account
recovery, or multi-device synchronization. Passwords are not stored as plain
text, but this design must not be treated as production authentication.

## Getting started

1. Install a Flutter SDK compatible with the version in `pubspec.yaml`.
2. Clone the repository:

   ```bash
   git clone https://github.com/AliaKhazendar/Booking-Dates-App.git
   cd Booking-Dates-App
   ```

3. Install dependencies and run the application:

   ```bash
   flutter pub get
   flutter run
   ```

## Quality checks

```bash
flutter analyze
flutter test
flutter build apk --debug
```

The canonical Android project is under `android/`, following the standard
Flutter project layout.
