# Fintech UI — Flutter Finance Dashboard

A Flutter finance-interface showcase focused on dashboard layout, card details and transaction history UI.

## Features

- Balance overview and card widgets
- Recent transaction and transaction-detail displays
- Statistics chart section
- Card-details screen and shared theme styling

## Technology stack

Flutter · Dart · fl_chart · Google Fonts · Font Awesome Flutter

## Interface previews

<p align="center"><img src="previews/HomePage.png" width="270" alt="Finance dashboard" />&nbsp; <img src="previews/CardDetails.png" width="270" alt="Card details screen" /></p>

## Getting started

### Prerequisites

- Flutter SDK and Dart compatible with [the project manifest](pubspec.yaml) (Dart constraint: `^3.7.2`).
- A supported device/emulator and the required platform development tools.

### Run locally

```bash
git clone https://github.com/ShaheerAli5/Flutterfintech_ui.git
cd Flutterfintech_ui
flutter pub get
flutter run
```

### Development checks

```bash
flutter analyze
flutter test
```

## Code overview

- [`lib/screens/home/`](lib/screens/home/)
- [`lib/screens/card_details/`](lib/screens/card_details/)
- [`lib/utils/`](lib/utils/)
- [`previews/`](previews/)

## Project status

A UI showcase only. It does not process payments, connect to bank accounts or move money.

Setup commands are provided as a development guide; a build or live deployment has not been verified as part of this documentation update.
