# Fitness Tracker

Flutter app for recording workouts, managing exercise sets, and tracking personal training progress.

## Preview

<p align="center">
  <img src="assets/readme/login.png" width="230" />
  &nbsp;&nbsp;
  <img src="assets/readme/trainings.png" width="230" />
  &nbsp;&nbsp;
  <img src="assets/readme/profile.png" width="230" />
</p>

<p align="center">
  <img src="assets/readme/new_workout.png" width="230" />
  &nbsp;&nbsp;
  <img src="assets/readme/exercises.png" width="230" />
  &nbsp;&nbsp;
  <img src="assets/readme/sets.png" width="230" />
</p>

## Demo

<p align="center">
  <img src="assets/readme/demo.gif" width="320" />
</p>

## Download

[Download Android APK](https://github.com/wyroxx/fitness-tracker/releases/download/v1.0.0/app-release.apk)

## Features

- Email/password authentication with persisted access and refresh tokens.
- Automatic token refresh on unauthorized API responses.
- Training history with expandable workout sessions and swipe-to-delete actions.
- Workout creation flow with exercise selection by muscle group.
- Set tracking for weight and reps.
- Profile screen with user stats and workout insight from AI.
- Loading, empty, and error states for the main data flows.

## Tech Stack

- Flutter / Dart
- Riverpod for dependency injection and state management
- GoRouter for navigation and auth redirects
- Dio for HTTP requests and interceptors
- flutter_secure_storage for token storage
- flutter_slidable for list actions
- GitHub Actions for format, analyze, and test checks

## Project Structure

```text
lib/
  app/                 App shell, routing, theme
  core/
    network/           Dio setup, API errors, auth interceptor, token refresh
    storage/           Secure token storage
    ui/                Shared UI components and states
    utils/             Shared utilities
  features/
    auth/              Login, registration, auth repository
    exercises/         Muscle groups and exercise list
    trainings/         Training history and models
    workout_editor/    Workout creation flow
    profile/           User profile, stats, workout insight
test/                  Unit and widget tests
```

## Configuration

The app expects a compatible REST API.

Backend repository: https://github.com/wyroxx/fitness-tracker-backend

By default, the app uses:
```text
http://localhost:8080
```

Override it with `API_BASE_URL`:

```bash
flutter run --dart-define=API_BASE_URL=https://fitness-tracker-backend-jxxn.onrender.com
```

## API Contract

The current client uses these endpoints:

```text
POST   /auth/login
POST   /auth/logout
POST   /auth/refresh
POST   /users
GET    /users/me
GET    /profile/stats
GET    /suggest-workout
GET    /trainings
POST   /trainings
DELETE /trainings/:id
GET    /muscle-groups
GET    /muscle-groups/:id/workout-types
```

## Getting Started

Install dependencies:

```bash
flutter pub get
```

Run the app with local backend:

```bash
flutter run --dart-define=API_BASE_URL=http://localhost:8080
```

Using the deployed version:

```bash
flutter run --dart-define=API_BASE_URL=https://fitness-tracker-backend-jxxn.onrender.com
```

Note: the deployed backend runs on free-tier hosting, so the first request after inactivity can take a few seconds due to cold start.

Run checks:

```bash
dart format --set-exit-if-changed lib test
flutter analyze
flutter test
```

Build web:

```bash
flutter build web --release --dart-define=API_BASE_URL=https://fitness-tracker-backend-jxxn.onrender.com
```

## Testing

Current tests cover:

- API exception mapping
- Date formatting
- Field validation rules
- Auth request and token models
- Exercise, profile, and training model parsing/serialization
- Repository behavior with a fake Dio adapter
- Primary button, primary text field, and error state widget behavior

Run the test suite:

```bash
flutter test
```

Generate coverage:

```bash
flutter test --coverage
```

## Current Status

The Flutter client is functional and passes format, analyzer, test, and web release build checks. A compatible backend API is required for full app usage.
