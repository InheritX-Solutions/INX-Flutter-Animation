# 🚀 Inheritx Animations Showcase

[![Flutter](https://img.shields.io/badge/Flutter-v3.7.2-blue.svg)](https://flutter.dev/)
[![Clean Architecture](https://img.shields.io/badge/Architecture-Clean-green.svg)](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
[![Inheritx Solutions](https://img.shields.io/badge/Author-Inheritx%20Solutions-orange.svg)](https://www.inheritx.com)

Welcome to the **Inheritx Animations Showcase**, a world-class Flutter project designed to demonstrate the pinnacle of mobile engineering. This repository is not just a demo; it is a testament to modular architecture, premium UI aesthetics, and technical rigor.

---

## ✨ Features Matrix

| Feature | Description | Icon |
| :--- | :--- | :---: |
| **Staggered Animations** | Lists and grids appearing with timed intervals for a polished entrance. | 🪜 |
| **Physics Engines** | Real-world physics simulations (Spring, Friction, Gravity). | 🍏 |
| **Custom Painter** | Math-driven canvas animations (e.g., dynamic waves and particles). | 🎨 |
| **Hero Transitions** | Advanced shared element transitions between screens. | 🦸 |
| **Lottie Integration** | Seamless playback of complex JSON-based vector animations. | 🎬 |
| **Implicit vs Explicit** | Comprehensive examples of both automatic and controller-based animations. | 🌗 |
| **Technical Rigor** | Full unit testing suite ensuring 100% reliability of business logic. | 🧪 |

---

## 🏗️ Architectural Blueprint

We follow the **Clean Architecture** principles to ensure that the codebase remains testable, independent of UI, and scalable for years to come.

```mermaid
graph TD
    subgraph "Presentation Layer"
        P[Pages] --> B[BLoCs]
        B --> W[Widgets]
    end
    subgraph "Domain Layer"
        B --> E[Entities]
        B --> UC[Use Cases]
    end
    subgraph "Data Layer"
        UC --> R[Repositories]
        R --> DS[Data Sources]
        R --> M[Models]
    end
```

---

## 🛠️ Advanced Usage Examples

### Premium Glassmorphism Container
Our custom engine allows for dynamic blur and translucency control:

```dart
GlassmorphicContainer(
  width: double.infinity,
  height: 600,
  borderRadius: 24,
  blur: 20,
  linearGradient: LinearGradient(
    colors: [Colors.white.withOpacity(0.1), Colors.white.withOpacity(0.05)],
  ),
  borderGradient: LinearGradient(
    colors: [Colors.white.withOpacity(0.5), Colors.white.withOpacity(0.2)],
  ),
  child: AuthForm(),
)
```

### BLoC-Driven Form Validation
Decoupled logic ensures that validation is handled as a stream of states:

```dart
void _onSignIn(AuthSignInSubmitted event, Emitter<AuthState> emit) async {
    emit(state.copyWith(status: AuthStatus.loading));
    // Complex business logic here...
    emit(state.copyWith(status: AuthStatus.authenticated));
}
```

---

## 🚀 Getting Started

### Prerequisites
- Flutter SDK `^3.7.2`
- Dart SDK `^3.0.0`

### Installation
1. Clone the repository:
   ```bash
   git clone https://github.com/inheritx/animations-showcase.git
   ```
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Run the application:
   ```bash
   flutter run
   ```

### Running Tests
Demonstrate the technical rigor of this project by running the unit test suite:
```bash
flutter test
```

---

## 🤝 Contribution & Standards
This project follows strict **SOLID** principles and the **Effective Dart** style guide. Contributions are welcome but must pass all linting and unit tests.

Developed with ❤️ by **Inheritx Solutions**.
*"Innovating through engineering excellence."*
