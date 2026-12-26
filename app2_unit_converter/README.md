# App 2 — Smart Unit & CGPA Calculator

Study Tools is a Flutter application for students, with two connected utility tabs.

## Features
- **Unit converter:** temperatures (°C, °F, K), lengths (m, cm, km, ft, in) and weights (kg, g, lb, oz); change units or swap them, then tap Convert. Empty/non-numeric inputs, negative lengths/weights and impossible temperatures are rejected.
- **CGPA calculator:** enter course name, credit units and letter grade A–F. Add or remove courses; totals and the credit-weighted GPA update automatically.
- **Five-point scale:** A=5, B=4, C=3, D=2, E=1, F=0. GPA = sum(credit units × grade points) ÷ sum(credit units). Add all courses across semesters to calculate CGPA; add one semester for its GPA.
- Material 3 UI, scrollable form layouts and state preserved between tabs. Calculator inputs are session-only.

## Run and test

From this generated Flutter project folder:

```sh
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
```

Use Android Studio with this app folder (not the parent repository), or connect a physical Android device and choose it with `flutter devices`. Do not commit generated build output.

## Files to explain during defence
- `lib/main.dart`: application, theme, Scaffold, TabBar and TabBarView.
- `lib/screens/converter_screen.dart`: form validation, unit selectors and conversion result. Uses StatefulWidget, controllers and setState.
- `lib/services/unit_converter.dart`: converts via Celsius, metres or kilograms, independent of UI.
- `lib/screens/cgpa_screen.dart`: dynamic course form, list and total summary.
- `lib/models/course.dart`: Course model; total credit units and weighted grade-point algorithm.
- `test/`: unit calculations and widget interaction tests.

### Quick demo
1. Convert 100 °C to °F. Result: 212 °F.
2. Switch to Length and convert 2 m to cm. Result: 200 cm.
3. Switch to CGPA and add a 3-unit grade A course and a 2-unit grade B course. Result: 4.60.
4. Remove the grade B course. Result updates to 5.00.
5. Enter invalid text or zero/negative credits to demonstrate validation.

## Screenshots
Capture the two running tabs using the guide supplied with this assignment package, and save them as PNG files in this application's `screenshots/` folder.
