# Flutter_Repo

A modern Flutter project implementing Clean Architecture and best practices.

## 🚀 Getting Started

This project serves as a robust starting point for Flutter applications, featuring a scalable architecture and essential integrations.

### Prerequisites

- Flutter SDK (Check `pubspec.yaml` for version requirements)
- Dart SDK

### Installation

1. Clone the repository
2. Run `flutter pub get` to install dependencies
3. Run `flutter run` to launch the app

---

## 🏗️ Arquitectura

El proyecto sigue los principios de **Clean Architecture** organizado por **Features**. Esta estructura facilita la escalabilidad, el mantenimiento y las pruebas.

Cada feature dentro de `lib/features` se divide en:

- **Domain**: Contiene las entidades de negocio, casos de uso e interfaces de repositorios. Es independiente de cualquier otra capa.
- **Data**: Implementaciones de repositorios, modelos de datos (DTOs) y fuentes de datos (Remote/Local).
- **Presentation**: Lógica de interfaz de usuario, widgets y manejo de estado (Providers).

### Estructura de Carpetas

```text
lib/
├── core/           # Configuraciones globales, DI, utilidades.
├── features/       # Módulos de la aplicación (e.g., catalog, jsonplaceholder).
│   └── feature_name/
│       ├── data/
│       ├── domain/
│       ├── presentation/
│       └── di/
├── shared/         # Componentes y temas compartidos.
└── main.dart       # Punto de entrada.
```

---

## 💉 Inyección de Dependencias (Service Locator)

El proyecto utiliza el patrón **Service Locator** para gestionar la inyección de dependencias, centralizado a través de la librería **[Get It](https://pub.dev/packages/get_it)**.

### Funcionamiento
1. **Container Global**: Se define un localizador global (usualmente nombrado como `sl` por *Service Locator*) en `lib/core/di/injection_container.dart`.
2. **Inicialización Modular**: Cada feature tiene su propia configuración de dependencias (ej. `initJsonPlaceholder()`), las cuales se registran en el container global al iniciar la aplicación.
3. **Tipos de Registro**:
   - `registerFactory`: Crea una nueva instancia cada vez que se solicita (común en Providers/Blocs).
   - `registerLazySingleton`: Crea una única instancia la primera vez que se solicita y la reutiliza (común en Repositorios y Casos de Uso).

Ejemplo de uso en el código:
```dart
final postProvider = sl<PostProvider>();
```

---

## 🛠️ Librerías Principales

- **[Provider](https://pub.dev/packages/provider)**: Gestión de estado simple y robusta.
- **[Get It](https://pub.dev/packages/get_it)**: Localizador de servicios para la inyección de dependencias.
- **[Http](https://pub.dev/packages/http)**: Realización de solicitudes de red.
- **[Flutter SVG](https://pub.dev/packages/flutter_svg)**: Renderizado de archivos SVG.
- **[Google Fonts](https://pub.dev/packages/google_fonts)**: Acceso fácil a la librería de fuentes de Google.
- **[Device Preview](https://pub.dev/packages/device_preview)**: Previsualización de la UI en diferentes dispositivos y resoluciones.

---

## 📊 Datos y API

El proyecto consume datos de:
- **JSONPlaceholder API**: Utilizado para ejemplos de CRUD y manejo de posts.
  - Base URL: `https://jsonplaceholder.typicode.com`

---

## 🎨 Temas y Estilos

Los estilos globales y el tema de la aplicación se gestionan en `lib/shared/theme`, permitiendo una consistencia visual en todo el proyecto y soporte para modo claro/oscuro (si está implementado).

---

## 🧪 Recursos Adicionales

- [Documentación oficial de Flutter](https://docs.flutter.dev/)
- [Clean Architecture en Flutter](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)
