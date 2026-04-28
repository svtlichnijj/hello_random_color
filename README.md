# Hello Random Color App

A simple Flutter application that displays **"Hello there"** in the center of the screen and changes the background color to a randomly generated RGB color on tap.

## Features

* Tap anywhere on the screen to generate a new random color
* Full RGB range support (16777216 colors)
* Clean and minimal UI
* No external libraries are used for color generation
* Static code analysis with `solid_lints`

## Tech Stack

* Flutter
* Dart

## Getting Started

```bash
flutter pub get
flutter run
```

To run the analysis, use
```bash
flutter analyze
```

## Code Quality

* Follows Clean Code principles
* Uses `solid_lints` for static analysis

## Notes

* Random color is generated using `Random.nextInt(256)` for each RGB channel 
* Or fully `Random.nextInt(16777216)` with opacity support
* The entire screen is tappable for better UX
