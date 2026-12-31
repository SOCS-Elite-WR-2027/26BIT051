# Gapora

Gapora is a Flutter-based citizen assist app that helps users find government services and manage documents.

## Features
- Splash + branded header/logo
- Home dashboard with welcome text, search, and service shortcuts
- Government services directory with working search/filter and service details
- Gap Checker questionnaire with recommended actions
- Document checklist with local persistence (add/toggle/reset)
- Help/FAQ screen
- Responsive blue-green glass UI (Material 3)

## Run

`ash
flutter pub get
flutter run
`

## Test

`ash
flutter analyze
flutter test
`

## Build release APK

`ash
flutter build apk --release
`

## Structure

- lib/core/ - shared core utilities/constants
- lib/models/ - data models
- lib/routes/ - app routing
- lib/screens/ - app screens
- lib/services/ - service/data layers (local storage)
- lib/theme/ - app theme
- lib/utils/ - helpers (responsive layout, etc.)
- lib/widgets/ - reusable UI widgets
