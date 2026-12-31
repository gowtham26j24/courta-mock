# Courta

> **Platform:** Android & Web (Flutter)  
> **Package ID:** `com.example.courta`  
> **Version:** `v1.0.0`  
> **Status:** `Completed — v1.0.0 (Prompt 25 — Final UI & Release)`

---

## Description

**Courta** is a modern, cross-platform Flutter application built on a clean, modular folder structure with a cohesive Material 3 design system and adaptive responsive layouts.

This initial setup milestone establishes the application foundation: brand-ready light and dark themes, reusable UI primitives, a local theme persistence service, and an adaptive navigation shell that scales smoothly across phones, tablets, and desktop/web viewports.

---

## What's Included

### Prompt 1 — Project Setup
- **Clean Folder Architecture:** Modular layers under `Source-Code/lib/` (`core/`, `models/`, `providers/`, `routes/`, `screens/`, `services/`, `theme/`, `utils/`, `widgets/`).
- **Professional Material 3 Theme:** Curated slate-indigo (`#1E3A5F`), teal-slate (`#2A7B7C`), and warm brass (`#C88A2E`) palette with dedicated light and dark themes, typography scale, spacing tokens, and consistent component styling.
- **Responsive Design:** Viewport-aware breakpoints (`< 600dp` compact, `600–1023dp` medium, `>= 1024dp` expanded) switching cleanly between a bottom `NavigationBar` and a compact/extended `NavigationRail`, paired with fluid multi-column layouts and max-width content constraints.
- **Theme Persistence:** Lightweight `ThemeController` (`ChangeNotifier`) backed by `SharedPreferences` via `StorageService` to remember system, light, or dark appearance preferences.

### Prompt 2 — Splash Screen & Navigation Flow
- **Custom Brand Logo (`CourtaLogo`):** Crisp, vector-painted geometric Courta emblem with inverted and shadow variants, reused consistently across the splash screen, compact app bar, and expanded navigation rail.
- **Animated Splash Screen (`SplashScreen`):** Full-screen gradient backdrop with subtle ambient rings, staggered logo scale/fade + pulsing halo, slide-in app name and tagline, pulsing 3-dot indicator, animated progress bar, and live loading status text.
- **Clean Route Navigation:** Launches at `AppRoutes.splash` (`/`), routes first-time users to `AppRoutes.onboarding` (`/onboarding`) and returning users straight to `AppRoutes.home` (`/home`) via `pushReplacementNamed` with a smooth fade/scale `PageRouteBuilder` transition so back navigation never returns to the splash screen.
- **Tab Back-Button Handling:** `PopScope` inside `AppShell` returns users from secondary tabs to `Home` before exiting the app.

### Prompt 3 — Onboarding Screen
- **Three Guided Learning Pages (`OnboardingScreen`):**
  1. **Court Terms (`Master Court Terms`)** — Plain-language courtroom vocabulary, roles, and context-rich examples.
  2. **Legal Awareness (`Build Legal Awareness`)** — Fundamental rights, step-by-step legal procedures, and everyday legal clarity.
  3. **Learning Activities (`Learn by Doing`)** — Interactive quizzes, mock case scenarios, and progress milestones.
- **Working Navigation Controls:** Supports horizontal swiping, tappable animated page indicator dots, **Next**, **Back** (on page 2), **Skip**, and **Get Started** buttons. **Skip** and **Get Started** persist completion via `StorageService` and replace the route with `/home`.
- **Responsive Layout:** Stacked vertical composition on mobile viewports and balanced side-by-side layout on tablet/desktop viewports (`maxWidth: 960`), with accessible light and dark mode contrast.
- **Replay Option:** Users can revisit the walkthrough anytime via **Settings → Replay onboarding**.
### Prompt 25 — Final UI & Release
- **Consistent Material 3 Design:** Unified slate-indigo (`#1E3A5F`), teal-slate (`#2A7B7C`), and warm brass (`#C88A2E`) palette, shared spacing/radius tokens, and accessible light/dark contrast across all 15 screens.
- **Smooth Navigation & Responsive Layouts:** Adaptive bottom `NavigationBar` (`< 600dp`), compact `NavigationRail` (`600–1023dp`), and extended `NavigationRail` (`>= 1024dp`) with fade/scale route transitions and `PopScope` tab handling.
- **Release Readiness:** Documented all milestones (Prompts 1–25), build commands, and verification status below. Run `flutter build apk --release` in `Source-Code/` once the Flutter SDK is installed.

### Prompt 24 — Testing & Bug Fixing
- **Static Audit & Fixes:** Removed unused `_QuizResultCard` dead code in `quiz_screen.dart` and unused local `colors` variable in `saved_screen.dart`; confirmed zero leftover template references.
- **Expanded Tests (`Source-Code/test/widget_test.dart`):** Added unit tests for `CourtaData.searchEntries`, `SavedTermsController`, `ProgressController`, and `ProfileController` alongside widget tests for splash routing, onboarding navigation, all 5 bottom navigation tabs, and theme mode switching.

### Prompt 23 — Database Integration (Local + Firebase Ready)
- **Local Database Layer (`LocalDatabaseService`):** Provides structured, JSON-backed table CRUD methods over `SharedPreferences` (`quiz_history`, `term_notes`, and offline-seeded `entries`) plus JSON backup export and reset support.
- **Firebase Sync Contract (`FirebaseSyncService`):** Defines cloud sync operations for learner profiles (`users/{uid}`), bookmarks (`users/{uid}/data/bookmarks`), and learning progress (`users/{uid}/data/progress`) with an offline-safe `NoOpFirebaseSyncService` default so the app compiles and runs without credentials.
- **Firestore Security Rules (`Source-Code/firestore.rules`):** Restricts all reads/writes to the authenticated owner (`request.auth.uid == userId`) and denies everything else by default.
- **To Connect a Live Firebase Project:**
  ```bash
  cd Source-Code
  flutter pub add firebase_core firebase_auth cloud_firestore
  dart pub global activate flutterfire_cli
  flutterfire configure
  ```
  Then deploy `Source-Code/firestore.rules` to your Firebase project and inject a Firestore-backed implementation of `FirebaseSyncService`.

### Prompt 22 — Settings Screen
- **Appearance & Accessibility (`ThemeController` + `SettingsScreen`):** Functional **System / Light / Dark** theme mode switcher and **Small / Normal / Large** text size selector applied app-wide via `MediaQuery.textScaler`.
- **Notification Preferences:** Persistent **Daily learning reminders** toggle saved via `SharedPreferences`.

### Prompt 21 — Profile Screen
- **Editable Learner Profile (`ProfileController` + `SettingsScreen`):** Displays learner initials avatar, name, role/learning goal, and an **Edit profile** dialog whose changes save permanently via `SharedPreferences`.
- **Learning Statistics & Completed Activities:** Shows live stat cards (**Completed**, **Best Quiz**, **Saved**) and a list of recently completed topics linking directly to `TermDetailScreen`.

### Prompt 20 — Daily Learning
- **Date-Based Rotation (`CourtaData.dailyTermForDate`):** Automatically selects one featured court term and short explanation based on the current calendar day.
- **Interactive Refresh & Navigation:** The **Daily Learning** card on **Home** includes a working **Refresh** button to cycle to another term, **Read example** (opens `TermDetailScreen`), and **Full glossary** (opens `CourtTermsScreen`).

### Prompt 19 — Learning Progress
- **Progress Dashboard (`ProgressScreen`):** Displays overall learning progress bar & percentage, summary stat cards (**Completed**, **Best Quiz**, **Quizzes Taken**), category-by-category completion bars, and recent quiz scores.
- **Automatic Persistence (`ProgressController` + `StorageService`):** Opening any topic in `TermDetailScreen` automatically marks it completed, and finishing a `QuizScreen` run automatically records the score permanently via `SharedPreferences`.
- **Route & Profile Wiring:** Registered `/progress` in `AppRoutes` and added a **Learning progress** link on the **Profile** tab.

### Prompt 18 — Bookmark System
- **Permanent Bookmark Storage (`SavedTermsController` + `StorageService`):** Saves and removes bookmarked term IDs permanently via `SharedPreferences`.
- **Bookmark Anywhere:** Users can toggle bookmarks directly from **Court Terms** rows, inside **Term Details**, and manage or remove them in the **Saved** tab.

### Prompt 17 — Flashcards
- **Interactive Flashcards (`FlashcardsScreen`):** 3D animated flip cards showing a **court term** on the front and its **plain-language meaning + example** on the back.
- **Working Controls:** Tap the card or press **Flip Card** / **Show Term** to flip, and use **Previous** / **Next** buttons to navigate through all legal terms with a live progress bar.
- **Route & Practice Tab Wiring:** Registered `/flashcards` in `AppRoutes` and added a **Flashcards** button on the **Practice** tab.

### Prompt 16 — Quiz Results
- **Detailed Results Page (`QuizResultsScreen`):** Displays overall score (`score / total` and percentage), pass/practice encouragement, and a full **Answer Review** list showing your answer, the correct answer, and plain-language explanations for every question.
- **Working Controls:** **Retry Quiz** resets the quiz cleanly; **Back to Practice** returns to the previous screen.

### Prompt 15 — Practice Quiz
- **Interactive Multiple-Choice Quiz (`QuizScreen`):** Covers court terminology, legal rights, and courtroom responsibilities with live progress bar and score counter.
- **Working Selection, Submission & Scoring:** Users select an option (highlighted before submission), tap **Submit Answer** to lock in their choice and reveal the explanation, and receive their final calculated score with **Try again** / **Back to Home** options.

### Prompt 14 — Real-Life Examples
- **Everyday Case Examples (`RealLifeExamplesScreen`):** 5 relatable real-life educational examples mapped directly to each stage of court procedure (**Unreturned Rental Deposit**, **Receiving a Summons Notice**, **Faulty Appliance Claim**, **Road Accident Compensation**, and **Challenging a Legal Error**).
- **Step-by-Step Navigation:** Includes tappable example chips, **Previous** / **Next example** buttons, and a direct link back to the **Court Procedure** guide.
- **Route & Tab Wiring:** Registered `/real-life-examples` in `AppRoutes` and added a quick link on the **Practice** tab.

### Prompt 13 — Court Procedure
- **Step-by-Step Guide (`CourtProcedureScreen`):** Beginner-friendly walkthrough of 5 courtroom stages: **1. Filing & Official Notice**, **2. Written Response**, **3. Evidence & Hearings**, **4. Arguments & Judgment**, and **5. Appeal & Review**.
- **Interactive Navigation:** Includes a progress bar, tappable stage pills, and working **Previous** / **Next step** / **Finish guide** buttons.
- **Route Wiring:** Registered `/court-procedure` in `AppRoutes` and updated `openCategory` so tapping **Court Procedure** from **Home** or **Learn** opens the guided walkthrough.

### Prompt 12 — Court Structure
- **Visual Hierarchy (`CourtStructureScreen`):** Interactive pyramid-style diagram of the **Indian Court Structure**: **Supreme Court of India**, **High Courts**, **District & Sessions Courts**, and **Subordinate & Special Courts** (including Family Courts and Lok Adalats).
- **Clickable Court Levels:** Tapping any level opens a detailed bottom sheet explaining its **jurisdiction**, **presiding authority**, **key role**, and an **educational example**.
- **Route & Library Wiring:** Registered `/court-structure` in `AppRoutes` and added a **Visual guides** card on the **Learn** tab.

### Prompt 11 — Responsibilities
- **Responsibilities Page (`ResponsibilitiesScreen`):** Explains citizen and courtroom duties (`Truthful Testimony`, `Respecting Court Orders`, `Keeping Written Records`) in clear, readable cards.
- **Clickable & Connected:** Every topic opens `TermDetailScreen` with its full explanation, real-life example, and persistent bookmark button; includes a shortcut to **Case Scenarios**.
- **Route Wiring:** Registered `/responsibilities` in `AppRoutes` and updated `openCategory` so tapping **Rights** or **Responsibilities** from **Home** or **Learn** opens their dedicated pages.

### Prompt 10 — Legal Rights
- **Educational Rights Page (`LegalRightsScreen`):** Introduces core citizen legal protections in simple English (`Right to a Fair Hearing`, `Presumption of Innocence`, `Access to Legal Aid`).
- **Working Topic Cards:** Every card opens `TermDetailScreen` with its full definition, simple explanation, real-life example, and persistent save button.
- **Practice Links & Route Wiring:** Registered `/legal-rights` in `AppRoutes`, connected the **Legal Rights Guide** shortcut, and added quick actions to **Daily Quiz** and **Case Scenarios**.

### Prompt 9 — Search Function
- **Shared Keyword Search (`CourtaData.searchEntries`):** Matches court terms and guides by **name**, **tag**, **description**, or **example keywords** (case-insensitive).
- **Live Results & No-Results State:** Both **Home** and **Court Terms** display real-time matching results with a clear button, result count, and a friendly no-results message with search suggestions when nothing matches.

### Prompt 8 — Term Details
- **Full-Page Detail View (`TermDetailScreen`):** Dedicated screen for every legal term and guide entry featuring a **Definition**, **Simple Explanation**, and **Real-Life Educational Example**.
- **Working Back & Save Buttons:** Both the app bar and bottom action bar include working **Back** and **Save Term / Saved** buttons with SnackBar confirmation.
- **Persistent Bookmarks (`SavedTermsController`):** Saved terms are persisted locally via `SharedPreferences` (`StorageService`) and automatically appear inside the **Saved** bottom navigation tab, where users can open or unsave them.
- **Connected Everywhere:** Tapping any term from **Home**, **Court Terms**, **Category Detail**, or **Saved** navigates to `/term-detail`.

### Prompt 7 — Court Terms
- **Dedicated Terminology Page (`CourtTermsScreen`):** Alphabetized A–Z list of important legal words (`Affidavit`, `Defendant`, `Jurisdiction`, `Plaintiff`, `Subpoena`, `Verdict`) with simple meanings, live search, and tag filter chips (`All`, `Document`, `Role`, `Authority`, `Order`, `Decision`).
- **Detailed Explanations:** Tapping any term opens `showEntryDetailSheet` with its full plain-language explanation and real-world example.
- **Route Wiring:** Registered `/court-terms` in `AppRoutes` and connected the **Glossary A–Z** shortcut directly to `CourtTermsScreen`.

### Prompt 6 — Court Categories
- **Five Structured Categories (`CourtaData`):**
  1. **Court Basics** — Civil vs. criminal cases, courtroom roles, and levels of courts.
  2. **Legal Terms** — Plain-language glossary (`Affidavit`, `Plaintiff`, `Defendant`, `Jurisdiction`, `Subpoena`, `Verdict`).
  3. **Rights** — Fair hearing, presumption of innocence, and access to legal aid.
  4. **Responsibilities** — Truthful testimony, respecting court orders, and keeping written records.
  5. **Court Procedure** — Filing & notice, evidence & hearings, and judgment & appeal.
- **Clickable Content Flow:** Every category card on **Home** and **Learn** opens `CategoryDetailScreen` with inline search filtering and tappable detail sheets showing real-world examples.

### Prompt 4 — Home Screen
- **Welcome Banner & Search:** Branded welcome card with quick actions (**Explore glossary**, **Take daily quiz**) and a live search bar filtering court terms, categories, and shortcuts in real time.
- **Categories & Shortcuts:** Responsive grids for `Court Terms`, `Legal Awareness`, `Court Procedures`, and `Rights & Duties`, plus quick-launch shortcuts (`Glossary A–Z`, `Daily Quiz`, `Case Scenarios`, `Legal Rights Guide`).
- **Connected Destinations:** Every button and card opens its real target screen (`CategoryDetailScreen` with inline filter & detail bottom sheet, `QuizScreen`, or `ScenariosScreen`).
- **Curated Offline Data:** Structured domain models in `lib/models/learning_item.dart` and offline content in `lib/core/data/courta_data.dart`.

### Prompt 5 — Bottom Navigation
- **Five Primary Tabs (`AppShell`):**
  1. **Home** — Welcome banner, live search, categories, shortcuts, and term of the day.
  2. **Learn** — Full category library and interactive activities overview.
  3. **Practice** — Quick access to the **Daily Quiz** and **Case Scenarios**.
  4. **Saved** — Bookmarked terms and guides with an empty-state shortcut to **Learn**.
  5. **Profile** — Appearance theme switcher, replay onboarding, layout diagnostics, and app info.
- **Adaptive & Back-Button Safe:** Uses Material 3 `NavigationBar` on compact screens and `NavigationRail` on tablet/desktop viewports, with `PopScope` returning secondary tabs to **Home** before exiting.
- **Widget Tests:** Updated coverage in `Source-Code/test/widget_test.dart` for all 5 navigation tabs alongside splash, onboarding, responsive shell, and theme switching.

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
│   │   │   ├── nav_destination_item.dart # Adaptive navigation item model
│   │   │   └── onboarding_page_item.dart # Onboarding slide data model
│   │   ├── providers/
│   │   │   ├── profile_controller.dart   # Editable learner profile state
│   │   │   ├── progress_controller.dart  # Completed topics & quiz score state
│   │   │   ├── saved_terms_controller.dart # Persisted bookmarked term IDs
│   │   │   └── theme_controller.dart     # Light/dark/system theme state
│   │   ├── routes/
│   │   │   └── app_routes.dart           # Centralized route configuration
│   │   ├── screens/
│   │   │   ├── splash_screen.dart        # Animated launch screen & loader
│   │   │   ├── onboarding_screen.dart    # 3-page responsive onboarding flow
│   │   │   ├── app_shell.dart            # 5-tab adaptive NavigationBar / Rail shell
│   │   │   ├── home_screen.dart          # Welcome, search, categories & shortcuts
│   │   │   ├── explore_screen.dart       # Learn tab: all categories & activities
│   │   │   ├── practice_screen.dart      # Practice tab: quiz & scenarios hub
│   │   │   ├── saved_screen.dart         # Saved tab: bookmarked items view
│   │   │   ├── category_detail_screen.dart # Filterable category entries
│   │   │   ├── court_terms_screen.dart   # A–Z searchable court terminology page
│   │   │   ├── court_structure_screen.dart # Visual Indian court hierarchy page
│   │   │   ├── court_procedure_screen.dart # Step-by-step court procedure guide
│   │   │   ├── real_life_examples_screen.dart # Everyday procedure examples
│   │   │   ├── legal_rights_screen.dart  # Citizen legal rights educational page
│   │   │   ├── responsibilities_screen.dart # Citizen & courtroom duties page
│   │   │   ├── term_detail_screen.dart   # Detailed term view with back & save
│   │   │   ├── quiz_screen.dart          # Interactive Daily Quiz
│   │   │   ├── quiz_results_screen.dart  # Quiz score, answers & explanations
│   │   │   ├── flashcards_screen.dart    # Interactive 3D flip flashcards
│   │   │   ├── progress_screen.dart      # Learning progress & quiz score dashboard
│   │   │   ├── scenarios_screen.dart     # Guided Case Scenarios
│   │   │   ├── activity_screen.dart      # Legacy empty-state activity feed
│   │   │   └── settings_screen.dart      # Profile tab: theme & app info
│   │   ├── services/
│   │   │   ├── firebase_sync_service.dart # Cloud Firestore sync contract & stub
│   │   │   ├── local_database_service.dart # Structured JSON-backed local DB layer
│   │   │   └── storage_service.dart      # SharedPreferences persistence wrapper
│   │   ├── theme/
│   │   │   ├── app_colors.dart           # Brand & neutral palette tokens
│   │   │   ├── app_typography.dart       # Material 3 typography scale
│   │   │   └── app_theme.dart            # Light & dark ThemeData
│   │   ├── utils/
│   │   │   └── responsive.dart           # ScreenSizeClass & ResponsiveLayout helpers
│   │   └── widgets/
│   │       ├── courta_logo.dart          # Custom geometric Courta emblem & lockup
│   │       ├── empty_state_view.dart     # Reusable empty-state placeholder
│   │       ├── responsive_center.dart    # Max-width centered layout wrapper
│   │       ├── section_header.dart       # Section heading with optional action
│   │       └── stat_card.dart            # Summary metric card
│   ├── test/
│   │   └── widget_test.dart              # Splash, onboarding, nav & theme tests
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
