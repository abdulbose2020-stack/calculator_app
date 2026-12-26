# Calculator App

A simple calculator built with Flutter and Dart. The project focuses on handling button input, updating displayed values with widget state, and performing basic arithmetic.

## Author

**Abdullahi Ahmad Bose**

## Screenshots

The screenshots below demonstrate the calculator interface and a sample arithmetic calculation.

<p align="center">
  <img src="screenshots/01-calculator.png" alt="Calculator app interface" width="40%" />
  <img src="screenshots/02-calculator.png" alt="Calculator app calculation display" width="40%" />
</p>

## Features

- Addition, subtraction, multiplication, and division.
- Decimal-point input.
- Clear current entry (`C`) and clear all (`AC`) controls.
- Backspace to remove the last displayed character.
- Error display for invalid calculations and division by zero.
- Reusable calculator buttons implemented in a separate widget.

## Calculation scope

The current calculation logic handles a single binary operation at a time (for example, `12 + 5`). It is a practice calculator rather than a full expression parser; operator precedence and chained expressions are not implemented.

## Tech stack

- Flutter
- Dart
- Material widgets

## Run locally

1. Install the [Flutter SDK](https://docs.flutter.dev/get-started/install).
2. Clone the repository and open the project directory.
3. Install dependencies:

   ```bash
   flutter pub get
   ```

4. Start the app:

   ```bash
   flutter run
   ```

## Project structure

- `lib/main.dart` — calculator state, input handling, arithmetic, and screen layout.
- `lib/widgets/calculator_button.dart` — reusable calculator key widget.

## Project status

This is a small learning project demonstrating Flutter UI composition and state updates.
