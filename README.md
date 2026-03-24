# Habit Tracker - Clean Architecture & Responsive UI

A professional-grade Flutter habit tracker application built with **Strict Clean Architecture**, featuring full responsiveness and production optimizations.

## 🚀 Key Features

- **Strict Clean Architecture**: Decoupled layers (`data`, `domain`, `presentation`) for maximum maintainability and testability.
- **Fully Responsive Design**: Powered by `flutter_screenutil` to ensure a consistent experience across all mobile and tablet screen sizes.
- **High-Performance UI**: Uses `HugeIcons` and `Google Fonts` for a modern, sleek aesthetic.
- **Local Persistence**: Robust data management using `SQLite` (sqflite).
- **State Management**: Reactive UI updates and Dependency Injection using `GetX`.
- **Production Optimized**: Pre-configured with R8/ProGuard shrinks and obfuscation for minimal APK size.

## 🛠️ Tech Stack

- **Framework**: [Flutter](https://flutter.dev)
- **State Management**: [GetX](https://pub.dev/packages/get)
- **Database**: [sqflite](https://pub.dev/packages/sqflite)
- **Responsiveness**: [flutter_screenutil](https://pub.dev/packages/flutter_screenutil)
- **Icons**: [HugeIcons](https://pub.dev/packages/hugeicons)

## 🏗️ Architecture Layers

### 1. Domain Layer
Contains the core business logic:
- **Entities**: Simple data classes.
- **Repositories**: Abstract interfaces for data operations.

### 2. Data Layer
Handles data persistence and external services:
- **Data Sources**: Direct database/API interaction (SQLite).
- **Repository Implementations**: Concrete logic for the domain interfaces.

### 3. Presentation Layer
UI and user interaction logic:
- **Bindings**: Dependency injection setups.
- **Controllers**: GetX controllers for state management.
- **Pages & Widgets**: Responsive UI components.

## 📱 Getting Started

### Prerequisites
- Flutter SDK (latest stable version)
- Android Studio / VS Code

### Installation
1. Clone the repository:
   ```bash
   git clone https://github.com/athalafzl/Habit_tracker_application.git
   ```
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Run the application:
   ```bash
   flutter run
   ```

## 📦 Production Build
To generate an optimized APK:
```bash
flutter build apk --release --obfuscate --split-debug-info=build/app/outputs/symbols --split-per-abi
```
