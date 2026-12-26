# Pocket Notes - Offline Notes & Task Manager

App 4 of the TAU CSC 307 Flutter holiday practical assignment.

## Features

- Add, read, edit and delete a note or task (title, body, timestamp).
- Pin important notes so they appear first.
- Mark tasks complete or incomplete.
- Search title and body as you type, without case sensitivity.
- Local JSON persistence using `shared_preferences`. No internet or account required.
- Input validation, responsive Material 3 layout, and a delete confirmation.

## Run

From the `app4_notes_app` directory:

```sh
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

Use `flutter devices` and `flutter run -d DEVICE_ID` to test on Android.

## Structure

- `lib/main.dart`: app entry point and Material theme.
- `lib/models/note.dart`: Note data model, JSON conversions and copyWith.
- `lib/services/note_store.dart`: asynchronous local JSON storage.
- `lib/screens/home_screen.dart`: list, search, CRUD, state and status changes.
- `lib/screens/note_editor.dart`: create/edit form and title validation.
- `lib/widgets/note_card.dart`: reusable note display and action buttons.
- `test/`: model, storage and widget tests.

## Screenshots

Capture two real screenshots while running the app: the home screen containing
some notes, and the note editor. Save in the `screenshots/` folder and link
them in the repository's root README.
