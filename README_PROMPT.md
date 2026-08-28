# 🚀 FULL-STACK FLUTTER AI FITNESS, NUTRITION & TRACKING APPLICATION
## Complete Architecture, Security, Business Logic & UI/UX Master Specification

---

## 📍 1. PROJECT VISION & GOAL
The objective of this project is to build a fully functional, production-ready, highly secure, offline-first (mock repository) **Flutter Fitness & Nutrition Tracking Application**. The UI/UX, styling, color palette, and screen designs must strictly mirror and build upon the reference layouts, source assets, and components found in `./stitch_surpass_ai_fitness_login`.

---

## 🛡️ 2. SECURITY & DATA PROTECTION REQUIREMENTS

To ensure production-grade security, the application must implement the following safeguards:

1. **Secure Local Storage:** 
   - Sensitive user tokens, session keys, and personal health metrics must NOT be stored in plain text. Use `flutter_secure_storage` (Keychain for iOS / KeyStore for Android) for all sensitive persistence.
2. **Input Validation & Sanitization:**
   - Strict client-side validation on all text inputs (Email, Password, Macro numeric inputs) to prevent injection and malformed data entries.
3. **Authentication & Session Lifecycle:**
   - Auto-logout capability on session expiration or unauthorized API responses.
   - Password fields must enforce visibility toggles, obscuring text by default.
4. **Environment Configuration & API Key Protection:**
   - Store API endpoints and keys securely using environment variables or a dedicated `env` config class. Never hardcode credentials in raw Dart code.
5. **Secure Network Layer:**
   - Network requests must be routed through a centralized `Dio` / `Http` client configured with timeout limits, header sanitization, and global error handling interceptors.

---

## 🎨 3. DESIGN SYSTEM & VISUAL STYLE GUIDE
The AI Agent must inspect all layout files, HTML, CSS, or Flutter snippets inside `./stitch_surpass_ai_fitness_login` and extract them into a modular theme configuration inside `lib/core/constants/theme.dart`:

* **Primary Background:** Deep Obsidian/Slate Black (`#0D1117` / `#121824`).
* **Card & Container Surfaces:** Glassmorphic translucent dark charcoal (`#1C2333` / `#252D3F`) with 12px to 16px corner radiuses (`BorderRadius.circular(16)`).
* **Accent Colors:**
  - *Primary Accent (Energy Green):* Electric Neon Green (`#00FF9D` / `#A3FF12`) for primary CTAs, completed progress indicators, active toggles, and checkmarks.
  - *Secondary Accent (Burn & Metrics):* Electric Cyan (`#00E5FF`) & Vibrant Coral (`#FF5757`) for calories burned, protein/fat/carbs indicators, and highlight stats.
* **Typography:** `Plus Jakarta Sans` or `Poppins` via Google Fonts. Numbers and calorie metrics should be ExtraBold with tight letter spacing (e.g., `34px` hero calorie display).

---

## 🏗️ 4. SOFTWARE ARCHITECTURE & TECH STACK

The application will follow a **Feature-First Clean Architecture** pattern:

1. **State Management:** `flutter_riverpod` (v2.x).
   - Each module (Auth, Dashboard, Nutrition, Workout) must have its dedicated `Notifier` or `AsyncNotifier`.
2. **Navigation & Routing:** `go_router`.
   - A persistent Bottom Navigation Bar wrapper (`ShellRoute`) to preserve screen states while switching tabs with redirect guards based on auth state.
3. **Data Layer & Security Services:**
   - Strongly typed Dart models (`UserModel`, `MealModel`, `MacroModel`, `WorkoutModel`) fed by secure mock repository classes ready for future encrypted REST API wiring.
4. **Hardware & AI Integrations:**
   - `image_picker` and `camera` UI interfaces to simulate snapping meal photos and uploading them for AI macro parsing.
5. **Data Visualization:**
   - `fl_chart` for weekly calories burned and workout duration bar charts.
   - `percent_indicator` for circular/segmented daily calorie goal progress rings.

---

## 📱 5. DETAILED SCREEN SPECIFICATIONS & BUSINESS LOGIC

### 🔑 A. Authentication Module (`/login` & `/signup`)
* **UI:** 100% pixel-perfect reproduction of the Login layout in `./stitch_surpass_ai_fitness_login`.
* **Business Logic & Security:** 
  - Validates email and password inputs with real-time regex checking.
  - On submit, credentials pass through `authControllerProvider`, securely save session state using `flutter_secure_storage`, and redirect via `GoRouter` to `/dashboard`.

### 📊 B. Main Dashboard Screen (`/dashboard`)
* **Header:** User profile avatar, "Welcome back, [Name] 👋", and daily workout streak badge (🔥 12 Days).
* **Hero Calorie Progress Ring:**
  - Giant center text displaying consumed vs. goal calories (e.g., `1,850 / 2,400 kcal`).
  - Animated circular progress ring using `percent_indicator`.
* **Macro Nutrient Breakdown Cards:**
  - Color-coded micro progress bars for Protein, Carbs, and Fats (e.g., Protein: 140g / 180g).
* **Active Workout Card:** Quick-start daily routine banner with estimated duration and burn rate.
* **AI Camera Quick-Scan CTA:** Prominent Neon Green button leading directly to the meal camera scanner.

### 🥗 C. AI Nutrition & Food Scanner Module (`/nutrition`)
* **Camera Viewfinder UI:** Full-screen camera/gallery picker interface with framing guidelines.
* **AI Analysis Simulation:** Sleek loading overlay with scanning animations ("Analyzing meal macros...").
* **Meal Detail & Macro Breakdown Screen:**
  - High-res photo preview at the top.
  - Extracted nutrition breakdown: Total Calories, Protein (g), Fat (g), Net Carbs (g).
  - Itemized ingredient list with editable quantity tags.
  - Primary Action Button: "Log Meal to Today's Journal" (`#00FF9D`).

### 🏋️ D. Workout & Fitness Hub (`/workout`)
* **Daily Plan List:** Scheduled exercises (e.g., Upper Body Hypertrophy, Legs & Core).
* **Interactive Set Tracker:** Weight x Reps inputs with checkboxes and an integrated countdown rest timer.
* **Weekly Analytics:** Interactive `fl_chart` bar graphs showing calories burned and active minutes over the last 7 days.

---

## 🛠️ 6. TARGET CODEBASE DIRECTORY STRUCTURE

OpenCode must build the `lib/` directory strictly following this modular layout:

```text
lib/
├── main.dart                          # App Entrypoint, ProviderScope & Secure Storage setup
├── core/
│   ├── constants/
│   │   ├── app_colors.dart            # Palette extracted from Stitch
│   │   ├── typography.dart            # GoogleFonts styles
│   │   └── theme.dart                 # Dark ThemeData configuration
│   ├── network/
│   │   └── secure_client.dart         # HTTP/Dio client with secure storage interceptors
│   ├── router/
│   │   └── app_router.dart            # GoRouter configuration with Auth Redirect Guards
│   ├── security/
│   │   └── secure_storage_service.dart # Encrypted storage wrapper for tokens
│   └── utils/
│       └── validators.dart            # Input sanitization and regex checkers
├── features/
│   ├── auth/
│   │   ├── presentation/              # login_screen.dart, signup_screen.dart
│   │   └── controllers/               # auth_controller.dart (Riverpod + SecureStorage)
│   ├── dashboard/
│   │   ├── presentation/              # dashboard_screen.dart
│   │   │   └── widgets/               # calorie_ring.dart, macro_bar.dart, streak_badge.dart
│   │   └── controllers/               # metrics_controller.dart
│   ├── nutrition/
│   │   ├── presentation/              # food_scanner_screen.dart, meal_detail_screen.dart
│   │   └── controllers/               # nutrition_controller.dart
│   └── workout/
│       ├── presentation/              # workout_hub_screen.dart, exercise_detail_screen.dart
│       └── controllers/               # workout_controller.dart
└── shared/
    ├── models/                        # user_model.dart, meal_model.dart, macro_model.dart, workout_model.dart
    └── widgets/                       # glass_card.dart, primary_button.dart, custom_nav_bar.dart