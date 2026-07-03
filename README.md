# KidSchool English — Flutter

Aplicación educativa interactiva para niños que aprenden inglés. Esta es la **Fase 1** del proyecto, desarrollada con Flutter.

---

## ¿Qué hace la app?

- Muestra 3 niveles de vocabulario: **Colors**, **Clothes** y **Days**
- Al entrar a cada nivel se ven las palabras en inglés con su emoji y traducción al español
- Navegación simple: pantalla de inicio → nivel → volver

---

## Requisitos previos

Antes de levantar el proyecto necesitan tener instalado:

| Herramienta | Versión recomendada | Descarga |
|---|---|---|
| Flutter SDK | 3.x o superior | https://flutter.dev |
| Android Studio | Cualquier versión reciente | https://developer.android.com/studio |
| Plugin Flutter | Instalado desde Android Studio | Incluido en Android Studio |
| Plugin Dart | Se instala junto con Flutter | Incluido automáticamente |
| Google Chrome o Edge | Versión actual | — |

---

## Estructura del proyecto

```
kidschool_app/
└── lib/
    ├── main.dart                  # Punto de entrada de la app
    ├── data/
    │   └── levels_data.dart       # Datos de niveles, palabras y emojis
    ├── screens/
    │   ├── home_screen.dart       # Pantalla de inicio con los niveles
    │   └── level_screen.dart      # Pantalla de vocabulario de cada nivel
    └── widgets/
        ├── level_card.dart        # Tarjeta de cada nivel en el inicio
        └── word_card.dart         # Tarjeta de cada palabra dentro del nivel
```

---

## Cómo levantar el proyecto desde cero

### Paso 1 — Instalar Flutter

1. Entrar a https://flutter.dev/docs/get-started/install y descargar Flutter para Windows
2. Descomprimir la carpeta en `C:\flutter`
3. Abrir las variables de entorno del sistema y agregar `C:\flutter\bin` al `Path`
4. Abrir una terminal nueva y verificar la instalación:
   ```powershell
   flutter --version
   ```

### Paso 2 — Instalar Android Studio

1. Descargar desde https://developer.android.com/studio e instalar
2. Al abrirlo, ir a **Plugins** y buscar **Flutter** → instalar (Dart se instala solo)
3. Verificar que todo esté bien:
   ```powershell
   flutter doctor
   ```
   Si aparecen advertencias sobre Android SDK o licencias, correr:
   ```powershell
   flutter doctor --android-licenses
   ```
   Y aceptar todo con `y`.

### Paso 3 — Crear el proyecto Flutter

Abrir una terminal (PowerShell o la terminal de Android Studio) y ejecutar:

```powershell
# Ir a la carpeta donde quieren guardar el proyecto
cd C:\Users\TuNombre\Documents

# Crear el proyecto
flutter create kidschool_app

# Entrar al proyecto
cd kidschool_app
```

### Paso 4 — Agregar los archivos del proyecto

Dentro de `kidschool_app/lib/` crear las carpetas:
- `data`
- `screens`
- `widgets`

Luego copiar cada archivo `.dart` en su carpeta correspondiente según la estructura mostrada arriba. El archivo `main.dart` reemplaza el que Flutter crea por defecto.

### Paso 5 — Instalar dependencias

```powershell
flutter pub get
```

Si no hay errores, el proyecto está listo.

### Paso 6 — Correr la app

**Opción A — En el navegador (más rápido):**
```powershell
flutter run -d web-server --web-port 8080
```
Luego abrir en Chrome o Edge: `http://localhost:8080`

**Opción B — En celular Android físico:**
1. En el celular: Ajustes → Acerca del teléfono → tocar **Número de compilación** 7 veces
2. Ajustes → Opciones de desarrollador → activar **Depuración USB**
3. Conectar el celular con cable USB y aceptar la confianza en el dispositivo
4. Verificar que Flutter lo detecta:
   ```powershell
   flutter devices
   ```
5. Correr la app:
   ```powershell
   flutter run
   ```

**Opción C — En emulador de Android:**
1. En Android Studio ir a **Device Manager** → **Create Device**
2. Elegir un modelo (ej. Pixel 6) y descargar una imagen de Android API 33
3. Iniciar el emulador y luego correr:
   ```powershell
   flutter run
   ```

---

## Comandos útiles mientras desarrollan

| Comando | Para qué sirve |
|---|---|
| `r` (en la terminal mientras corre) | Hot reload — aplica cambios al instante |
| `R` | Hot restart — reinicia la app completa |
| `q` | Detiene la app |
| `flutter analyze` | Revisa si hay errores en el código |
| `flutter pub get` | Descarga o actualiza dependencias |

---

## Cómo agregar más niveles

Solo editar el archivo `lib/data/levels_data.dart` y agregar un nuevo objeto al arreglo `levels`:

```dart
Level(
  title: 'Animals',
  titleSpanish: 'Animales',
  emoji: '🐶',
  color: 0xFFE53935,
  description: 'Aprende los animales en inglés',
  words: [
    WordItem(english: 'Dog',  spanish: 'Perro', emoji: '🐶'),
    WordItem(english: 'Cat',  spanish: 'Gato',  emoji: '🐱'),
    WordItem(english: 'Bird', spanish: 'Pájaro', emoji: '🐦'),
  ],
),
```

El nuevo nivel aparece automáticamente en la pantalla de inicio sin tocar ningún otro archivo.

---

## Fases del proyecto

| Fase | Estado | Descripción |
|---|---|---|
| Fase 1 | ✅ Completada | Interfaz básica, 3 niveles de vocabulario, navegación simple |
| Fase 2 | ⏳ Pendiente | Más niveles, sistema de puntuación, mejoras de diseño |
| Fase 3 | 🔮 Futuro | Registro de usuarios, guardado de progreso, base de datos, sonidos |

---

## Equipo

Proyecto escolar desarrollado por estudiantes de grado 11.


# kidschool_app

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
