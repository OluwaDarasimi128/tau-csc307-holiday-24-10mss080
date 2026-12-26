# TAU CSC 307 — Flutter Holiday Practical Assignment

**Student:** Adenikinju OluwaDarasimi Samuel  
**Matric number:** 24/10MSS080  
**Department:** Software Engineering  
**Level:** 300  
**Flutter SDK:** 3.50.4 (verify with `flutter --version` on your laptop)

Software Engineering students were instructed to choose two of the four applications. This repository contains App 2 and App 4.

## App 2 — Smart Unit & CGPA Calculator

- Temperature, length and weight conversions with validated inputs.
- Course credit units and grades (A–F); weighted GPA/CGPA calculation.
- Dynamic course addition and removal.

```bash
cd app2_unit_converter
flutter pub get
flutter run
```

### Screenshots

| Unit converter | CGPA calculator |
|---|---|
| ![Unit converter](app2_unit_converter/screenshots/unit_converter.png) | ![CGPA calculator](app2_unit_converter/screenshots/cgpa_calculator.png) |

## App 4 — Offline Notes & Task Manager

- Create, view, edit and delete notes/tasks with timestamps.
- Search titles or content in real time.
- Pin important entries and mark tasks complete.
- Store notes on the device using JSON and shared_preferences, so entries survive restarts.

```bash
cd app4_notes_app
flutter pub get
flutter run
```

### Screenshots

| Notes list | Note editor |
|---|---|
| ![Notes list](app4_notes_app/screenshots/notes_list.png) | ![Note editor](app4_notes_app/screenshots/note_editor.png) |

## Quality checks

Run these commands inside each app directory:
```bash
flutter analyze
flutter test
```

Both apps retain Flutter's generated platform files and default ignore rules. No build or .dart_tool directories should be committed.
