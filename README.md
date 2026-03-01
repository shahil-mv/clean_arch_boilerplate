# Flutter Clean Architecture Boilerplate

[![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=flat&logo=Flutter&logoColor=white)](https://flutter.dev)
[![Clean Architecture](https://img.shields.io/badge/Architecture-Clean-green.svg)](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
[![BLoC](https://img.shields.io/badge/State%20Management-BLoC-blue.svg)](https://pub.dev/packages/flutter_bloc)

A production-ready Flutter boilerplate designed for scalability, maintainability, and testability. This repository implements **Clean Architecture** principles combined with modern Flutter best practices, developed with over 5 years of professional mobile engineering experience.

## 🏗 Architectural Philosophy

This project is built on the foundation of **Domain-Driven Design (DDD)** and **Clean Architecture**. The core objective is **Separation of Concerns**, ensuring that the business logic remains independent of the UI, database, and external APIs.

### The Three Layers:

1.  **Data Layer**:
    *   **Repositories**: Concrete implementations of domain repository interfaces.
    *   **Data Sources**: Remote (Retrofit) and Local providers.
    *   **Models**: Data transfer objects (DTOs) with JSON serialization (using `freezed` & `json_serializable`).
2.  **Domain Layer** (The "Heart"):
    *   **Entities**: Pure business objects.
    *   **Repositories (Interfaces)**: Contract definitions for the data layer.
    *   **Usecases**: Specific business logic actions. This layer contains zero dependencies on external libraries.
3.  **Presentation Layer**:
    *   **BLoC/Cubit**: State management with `flutter_bloc`.
    *   **Pages & Widgets**: Declarative UI built with Flutter.
    *   **Routing**: Type-safe navigation using `auto_route`.

## 🚀 Key Features

*   **Dependency Injection**: Powered by `get_it` and `injectable` for robust decoupling.
*   **Type-Safe Networking**: Implementation using `retrofit` and `dio` with automated error logging and Cloudflare bypass headers.
*   **Immutable Models**: Full use of `freezed` for value equality and state management safety.
*   **Modular Routing**: Declarative, type-safe navigation with `auto_route`.
*   **Functional Programming**: Integration of `dartz` for handling failures and errors via `Either` types.
*   **Linting & Quality**: Strict analysis rules enforced via `flutter_lints`.

## 🛠 Tech Stack

| Feature | Library |
| :--- | :--- |
| **State Management** | [flutter_bloc](https://pub.dev/packages/flutter_bloc) |
| **Dependency Injection** | [injectable](https://pub.dev/packages/injectable) / [get_it](https://pub.dev/packages/get_it) |
| **Networking** | [dio](https://pub.dev/packages/dio) / [retrofit](https://pub.dev/packages/retrofit) |
| **Navigation** | [auto_route](https://pub.dev/packages/auto_route) |
| **Data Classes** | [freezed](https://pub.dev/packages/freezed) |
| **Functional Error Handling** | [dartz](https://pub.dev/packages/dartz) |

## 📦 Getting Started

### Prerequisites
*   Flutter SDK: `^3.10.4`
*   Dart SDK: `^3.10.4`

### Setup
1. Clone the repository
2. Run dependency fetch:
   ```bash
   flutter pub get
   ```
3. Generate code (BLoC, Injectable, Retrofit, Freezed):
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

## 👨‍💻 Developed by an Expert
This boilerplate reflects industry-standard patterns used in high-traffic production apps. Every architectural choice—from the use of `Dartz` for functional error flow to the rigorous separation of domain usecases—is designed to minimize technical debt and maximize team velocity.

---
*Created with focus on Engineering Excellence.*


Built with ❤️ by Mohammed Shahil