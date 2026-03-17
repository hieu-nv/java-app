# Task Management Service

A modern, high-performance task management application built with Java 25 and Spring Boot 4.0.3. This project follows **Clean Architecture** principles, utilizing a multi-module Gradle structure for clear separation of concerns.

## 🚀 Key Features

- **RESTful API**: Clean and simple endpoints for task management.
- **Clean Architecture**: Decoupled domain logic, persistence, and presentation layers.
- **Modern Tech Stack**: Leveraging the latest Java 25 features and Spring Boot 4.
- **In-Memory Storage**: Uses H2 database for quick setup and testing.
- **Multi-Module Gradle**: Optimized build times and better code organization.

## 🏗️ Architecture Overview

The project is structured into four main modules:

- **`api`**: The entry point and presentation layer. Contains REST controllers and the Spring Boot application setup.
- **`core`**: The heart of the application. Contains domain models (`Task`), repository interfaces, and use cases (business logic). It has no external dependencies.
- **`data`**: The infrastructure layer for persistence. Implements the `core` repository interfaces using Spring Data JPA and H2.
- **`gateway`**: (WIP) Infrastructure for external communication and infrastructure-specific gateways.

## 🛠️ Technology Stack

- **Language**: Java 25
- **Framework**: Spring Boot 4.0.3
- **Build Tool**: Gradle 8+
- **Database**: H2 (In-memory)
- **Persistence**: Spring Data JPA
- **Testing**: JUnit 5, Spring Boot Test

## 📋 Prerequisites

- **Java Development Kit (JDK) 25** or higher.
- **Gradle 8.0** or higher (or use the provided wrapper).

## 🚦 Getting Started

### 1. Clone the repository
```bash
git clone <repository-url>
cd java-app
```

### 2. Build the project
```bash
./gradlew build
```

### 3. Run the application
You can start the service using the Gradle wrapper:
```bash
./gradlew :api:bootRun
```

Alternatively, run the `MainApp` class from the `api` module in your IDE.

## 📡 API Reference

| Method | Endpoint | Description |
|--------|----------|-------------|
| `GET`  | `/tasks` | Retrieve all tasks |

### Sample Response
```json
[
  {
    "id": 1,
    "title": "Setup Project",
    "description": "Initialize the multi-module project structure."
  }
]
```

## 🧪 Testing

Run all tests across all modules using:
```bash
./gradlew test
```

---
> [!NOTE]
> This project uses experimental versions of Java and Spring Boot. Ensure your environment is correctly configured to support Java 25.
