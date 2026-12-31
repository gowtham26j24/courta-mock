# Courta

> **Platform:** Android & Web (Flutter)  
> **Package ID:** `com.example.courta`  
> **Version:** `v1.0.0`  
> **Status:** `In Progress — Prompt 1 (Project Setup)`

---

## Description

**Courta** is a modern, cross-platform Flutter application built on a clean, modular folder structure with a cohesive Material 3 design system and adaptive responsive layouts.

This initial setup milestone establishes the application foundation: brand-ready light and dark themes, reusable UI primitives, a local theme persistence service, and an adaptive navigation shell that scales smoothly across phones, tablets, and desktop/web viewports.

---

## What's Included (Prompt 1 — Project Setup)

- **Clean Folder Architecture:** Modular layers under `Source-Code/lib/` (`core/`, `models/`, `providers/`, `routes/`, `screens/`, `services/`, `theme/`, `utils/`, `widgets/`).
- **Professional Material 3 Theme:** Curated slate-indigo (`#1E3A5F`), teal-slate (`#2A7B7C`), and warm brass (`#C88A2E`) palette with dedicated light and dark themes, typography scale, spacing tokens, and consistent component styling.
- **Responsive Design:** Viewport-aware breakpoints (`< 600dp` compact, `600–1023dp` medium, `>= 1024dp` expanded) switching cleanly between a bottom `NavigationBar` and a compact/extended `NavigationRail`, paired with fluid multi-column layouts and max-width content constraints.
- **Theme Persistence:** Lightweight `ThemeController` (`ChangeNotifier`) backed by `SharedPreferences` via `StorageService` to remember system, light, or dark appearance preferences.
- **Widget Tests:** Starter test coverage in `Source-Code/test/widget_test.dart` for compact navigation, wide navigation rail switching, and theme mode updates.

---

## Technology Used

| Category | Technology / Tool |
|---|---|
| **Framework & Language** | Flutter, Dart (`^3.14.3`) |
| **UI & Design** | Material 3 (`material_ui: ^1.14.0`), custom light & dark themes, responsive layout |
| **State Management** | `ChangeNotifier` (`ThemeController`) + `ListenableBuilder` |
| **Local Storage** | `shared_preferences: ^2.5.3` (`StorageService`) |
| **Testing & Quality** | `flutter_test`, `flutter_lints: ^6.0.0` |
| **Version Control** | Git (`commit-progression-changelog-builder` workflow) |

---

## Folder Structure

```text
.
├── Source-Code/                          # Flutter application root
│   ├── android/                          # Android project (com.example.courta)
│   ├── web/                              # Web project (title/manifest configured for Courta)
│   ├── lib/
│   │   ├── main.dart                     # App entry point & storage initialization
│   │   ├── app.dart                      # Root MaterialApp, themes & routing
│   │   ├── core/
│   │   │   └── constants/
│   │   │       ├── app_constants.dart    # App metadata, keys & breakpoints
│   │   │       └── app_spacing.dart      # Spacing & border radius tokens
│   │   ├── models/
│   │   │   └── nav_destination_item.dart # Adaptive navigation item model
│   │   ├── providers/
│   │   │   └── theme_controller.dart     # Light/dark/system theme state
│   │   ├── routes/
│   │   │   └── app_routes.dart           # Centralized route configuration
│   │   ├── screens/
│   │   │   ├── app_shell.dart            # Adaptive NavigationBar / NavigationRail shell
│   │   │   ├── home_screen.dart          # Overview dashboard
│   │   │   ├── explore_screen.dart       # Modular workspace overview
│   │   │   ├── activity_screen.dart      # Empty-state activity feed
│   │   │   └── settings_screen.dart      # Theme switcher & layout diagnostics
│   │   ├── services/
│   │   │   └── storage_service.dart      # SharedPreferences persistence wrapper
│   │   ├── theme/
│   │   │   ├── app_colors.dart           # Brand & neutral palette tokens
│   │   │   ├── app_typography.dart       # Material 3 typography scale
│   │   │   └── app_theme.dart            # Light & dark ThemeData
│   │   ├── utils/
│   │   │   └── responsive.dart           # ScreenSizeClass & ResponsiveLayout helpers
│   │   └── widgets/
│   │       ├── empty_state_view.dart     # Reusable empty-state placeholder
│   │       ├── responsive_center.dart    # Max-width centered layout wrapper
│   │       ├── section_header.dart       # Section heading with optional action
│   │       └── stat_card.dart            # Summary metric card
│   ├── test/
│   │   └── widget_test.dart              # Responsive shell & theme widget tests
│   └── pubspec.yaml                      # Package metadata & dependencies
├── apk/                                  # Compiled release APK/AAB output
├── assets/
│   └── screenshots/                      # Development screenshots
├── .agents/                              # Commit progression changelog builder skill
├── setup/                                # Setup scripts & workflow instructions
├── CHANGELOG.md                          # Commit progression history
└── README.md                             # Project overview & setup guide
```

---

## Responsive Breakpoints

| Size Class | Width | Navigation | Grid Columns |
|---|---|---|---|
| **Compact (Mobile)** | `< 600dp` | Bottom `NavigationBar` | 1–2 columns |
| **Medium (Tablet)** | `600–1023dp` | Compact `NavigationRail` | 2 columns |
| **Expanded (Desktop/Web)** | `>= 1024dp` | Extended `NavigationRail` | 3–4 columns (max width `1200dp`) |

---

## Getting Started

### Prerequisites
- Flutter SDK (compatible with Dart `^3.14.3` and `material_ui: ^1.14.0`)
- Android Studio / Android SDK & JDK (for Android builds) or Chrome (for web preview)
- Git

### Run Locally
```bash
cd Source-Code
flutter pub get

# Run on Chrome (web preview)
flutter run -d chrome --web-port=8080

# Run on a connected Android device / emulator
flutter run
```

### Analyze & Test
```bash
cd Source-Code
flutter analyze
flutter test
```

### Build Release APK
```bash
cd Source-Code
flutter build apk --release
```

---

## Verification Status

| Check | Command | Result |
|---|---|---|
| Static Analysis | `flutter analyze` | Not run — Flutter SDK not installed in this environment |
| Widget Tests | `flutter test` | Not run — Flutter SDK not installed in this environment |
| Release Build | `flutter build apk --release` | Pending |

---

## App Icon (Optional)

To set a custom Android app icon:
1. Place a square PNG image at `assets/icon.png` (recommended `1024×1024`).
2. Run inside `Source-Code/`:
   ```bash
   flutter pub get
   dart run flutter_launcher_icons
   ```
3. Rebuild the app/APK.

---

## Changelog

Every milestone is tracked using a two-commit progression workflow.  
View the full history in [CHANGELOG.md](CHANGELOG.md).
