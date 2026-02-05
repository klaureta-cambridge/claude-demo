# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

A Flutter application using **Clean Architecture** with **Feature-First** organization and **BLoC** state management. All development follows **strict TDD (Test-Driven Development)** with the red-green-refactor approach.

## Architecture

### Feature-First Clean Architecture

Each feature is organized into its own directory with three layers:

```
lib/features/<feature_name>/
  ├── data/
  │   ├── datasources/     # Remote/Local data sources
  │   ├── models/          # Data models (JSON serialization)
  │   └── repositories/    # Repository implementations
  ├── domain/
  │   ├── entities/        # Business entities (plain Dart objects)
  │   ├── repositories/    # Repository interfaces (contracts)
  │   └── usecases/        # Business logic use cases
  └── presentation/
      ├── bloc/            # BLoC/Cubit state management
      ├── pages/           # Screen widgets
      └── widgets/         # Feature-specific widgets
```

### Dependency Rules

- **Domain layer**: No dependencies on other layers (pure Dart)
- **Data layer**: Depends only on Domain layer
- **Presentation layer**: Depends only on Domain layer
- Data sources and repository implementations are injected into use cases

## Commands

### Development

```bash
# Run the app on connected device/emulator
flutter run

# Run with hot reload enabled (default)
flutter run --hot

# Run on specific device
flutter run -d <device_id>

# List available devices
flutter devices
```

### Testing (TDD Workflow)

```bash
# Run all tests
flutter test

# Run a single test file
flutter test test/features/<feature>/domain/usecases/<usecase>_test.dart

# Run tests with coverage
flutter test --coverage

# Run tests in watch mode (requires package)
flutter test --watch

# Run widget tests only
flutter test test/ --tags=widget

# Run unit tests only
flutter test test/ --tags=unit
```

### Code Quality

```bash
# Run static analysis
flutter analyze

# Fix auto-fixable lint issues
dart fix --apply

# Format all Dart files
dart format .

# Format specific file
dart format lib/features/<feature>/domain/entities/<entity>.dart
```

### Dependencies

```bash
# Get dependencies
flutter pub get

# Update dependencies
flutter pub upgrade

# Check for outdated packages
flutter pub outdated
```

## TDD Red-Green-Refactor Process

### CRITICAL: Test-First Development

1. **RED Phase**: Write ONE failing test
   - Test file mirrors lib/ structure with `_test.dart` suffix
   - Use BDD-style naming: `'should return X when Y happens'`
   - Test must fail initially (red) to validate it's testing correctly

2. **GREEN Phase**: Write minimal implementation to pass the test
   - Only write enough code to make the current test pass
   - Do not add extra features or "nice-to-haves"

3. **REFACTOR Phase**: Improve code while keeping tests green
   - Clean up code smells
   - Improve naming and structure
   - All tests must still pass

4. **ITERATE**: Move to next requirement and repeat

### Test Organization

Tests mirror the lib/ directory structure:
```
test/features/<feature>/
  ├── data/
  │   ├── datasources/<datasource>_test.dart
  │   ├── models/<model>_test.dart
  │   └── repositories/<repository>_impl_test.dart
  ├── domain/
  │   ├── entities/<entity>_test.dart
  │   └── usecases/<usecase>_test.dart
  └── presentation/
      └── bloc/<bloc>_test.dart
```

### Test Naming Conventions

Use BDD-style descriptive names:

```dart
group('GetUser', () {
  test('should return User when repository call succeeds', () { });
  test('should throw ServerException when repository call fails', () { });
  test('should throw NetworkException when device is offline', () { });
});
```

## State Management with BLoC

- Use `flutter_bloc` for state management
- Each feature has its own BLoC/Cubit in `presentation/bloc/`
- BLoCs call use cases from domain layer
- Test BLoCs using `bloc_test` package

### BLoC Structure

```dart
// Events: Define user actions
abstract class FeatureEvent {}

// States: Define UI states
abstract class FeatureState {}

// BLoC: Handle events and emit states
class FeatureBloc extends Bloc<FeatureEvent, FeatureState> {
  final UseCase useCase;
  // Use cases injected via constructor
}
```

## Development Workflow

1. **Create Feature Structure**: Set up folders for new feature following Clean Architecture
2. **Write Domain Layer (TDD)**:
   - Write entity test → implement entity
   - Write use case test → implement use case
   - Write repository interface (no test needed, just contract)
3. **Write Data Layer (TDD)**:
   - Write model test → implement model
   - Write repository implementation test → implement repository
   - Write data source test → implement data source
4. **Write Presentation Layer (TDD)**:
   - Write BLoC test → implement BLoC
   - Write widget tests → implement UI

## Key Dependencies

- **bloc** (^9.2.0) & **flutter_bloc** (^9.1.1): State management
- **bloc_test** (^10.0.0): BLoC testing utilities
- **patrol** (^4.1.0): Advanced UI testing
- **flutter_lints** (^6.0.0): Linting rules

## Important Notes

- **Always write tests BEFORE implementation** - this is non-negotiable
- Each test file must test one class/unit of functionality
- Use mocks for external dependencies (repositories, data sources)
- Keep entities as plain Dart objects with no Flutter dependencies
- Repository interfaces live in domain layer, implementations in data layer
- Never import presentation or data layer into domain layer
