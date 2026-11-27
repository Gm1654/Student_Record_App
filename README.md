<<<<<<< HEAD
﻿# Student Records App

A Flutter app for managing student records on mobile devices. Student information is saved locally in SQLite, so it remains available after the app closes.

## Features

- Add, view, edit, search, sort, and delete student records
- Store each student's name, roll number, department, and GPA
- Prevent duplicate roll numbers
- Sort records by name, roll number, or GPA
- Browse student details
- Store data locally with SQLite

## Built with

- Flutter and Dart
- Provider for app state management
- SQLite via `sqflite`

## Requirements

- Flutter SDK compatible with the Dart SDK constraint in `pubspec.yaml`
- Android Studio and an Android emulator, or an Android phone with USB debugging enabled

## Getting started

From the project directory, install dependencies:

```sh
flutter pub get
```

List connected devices and run the app:

```sh
flutter devices
flutter run
```

To select a particular device, use its ID from `flutter devices`:

```sh
flutter run -d DEVICE_ID
```

You can start an Android emulator in Android Studio's Device Manager before running the app.

## Project layout

```text
lib/
  database/    SQLite database helper
  models/      Student and department data models
  providers/   Student state and data operations
  screens/     Student list, form, and detail screens
```

## Data storage

The app creates a local SQLite database named `student_records.db` on the device at runtime. It is stored in the platform's app data directory and is not included in this repository.

## License

No license has been specified yet.
=======
# Student_Record_App
A Flutter mobile app that stores and manages student information on the device using SQLite.
>>>>>>> origin/ghulame.mustafa.33886305
