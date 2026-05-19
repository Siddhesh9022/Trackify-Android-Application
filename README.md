# Trackify — Mobile App (Flutter)

**Trackify** is a personal finance app for tracking monthly expenses, income, bank balances, cash, and savings (including SIPs). **This repository contains only the mobile client** built with Flutter. It talks to the same REST API as the Trackify web app.

| Repository | What it contains |
|------------|------------------|
| **This repo** | Flutter mobile app (Android / iOS) |
| **[Trackify (backend + web)](https://github.com/Siddhesh9022/Trackify)** | FastAPI backend, React web frontend, MySQL schema, `.env` setup, API docs |

You must run the **backend** from the linked repo before the mobile app can sign in or load data.

---

## Table of contents

- [Architecture](#architecture)
- [Technology stack](#technology-stack)
- [What is in this repository](#what-is-in-this-repository)
- [Features](#features)
- [Prerequisites](#prerequisites)
- [Getting started (step by step)](#getting-started-step-by-step)
- [Configure the API base URL](#configure-the-api-base-url)
- [Build for release](#build-for-release)
- [Project structure](#project-structure)
- [How the app connects to the backend](#how-the-app-connects-to-the-backend)
- [Troubleshooting](#troubleshooting)
- [Related documentation](#related-documentation)
- [License](#license)

---

## Architecture

```mermaid
flowchart LR
  subgraph mobile ["This repo — Flutter mobile"]
    App[Trackify Mobile App]
  end
  subgraph backend_repo ["github.com/Siddhesh9022/Trackify"]
    API[FastAPI Backend :8000]
    Web[React Web App :5173]
    DB[(MySQL)]
  end
  App -->|HTTPS / HTTP REST + JWT| API
  Web -->|/api proxy| API
  API --> DB
```

- **Mobile (here):** UI, local session (JWT in `shared_preferences`), HTTP via Dio.
- **Backend (other repo):** Auth, expenses, income, banks, cash, savings, summaries, CSV export.
- **Web (other repo):** Full-featured browser UI; optional if you only use mobile.

---

## Technology stack

### Mobile app (this repository)

| Area | Technology |
|------|------------|
| Framework | [Flutter](https://flutter.dev/) 3.x |
| Language | Dart 3.x (`sdk: '>=3.0.0 <4.0.0'`) |
| State management | [Provider](https://pub.dev/packages/provider) |
| HTTP client | [Dio](https://pub.dev/packages/dio) (interceptors, JWT header) |
| Local storage | [shared_preferences](https://pub.dev/packages/shared_preferences) |
| UI | Material Design 3, custom theme (`lib/theme/app_theme.dart`) |
| Charts / dates | `fl_chart`, `date_picker_timeline`, `intl` |
| Forms | `form_field_validator` |

### Backend & web (separate repository)

See the **[Trackify backend + web README](https://github.com/Siddhesh9022/Trackify)** for the full stack:

| Layer | Technology |
|-------|------------|
| Backend | Python, FastAPI, SQLAlchemy, Uvicorn |
| Database | MySQL (`Money_Track`) |
| Auth | Argon2, JWT, email OTP (SMTP) |
| Web frontend | React 18, Vite, Tailwind CSS v4 |

The mobile app does **not** embed a database or API server—it is a **thin client** over the backend API.

---

## What is in this repository

| Path | Purpose |
|------|---------|
| `lib/` | All Dart source (screens, providers, API client, models, theme) |
| `android/` | Android Gradle project and `MainActivity` |
| `ios/` | iOS Xcode project |
| `assets/` | Images and icons |
| `pubspec.yaml` | Dependencies and app metadata (`money_tracker`) |
| `QUICK_START.md` | Short walkthrough for day-to-day development |
| `test/` | Widget / unit tests (if present) |

**Not included here (use the [backend repo](https://github.com/Siddhesh9022/Trackify)):**

- `backend/` (FastAPI, `main.py`, `.env`)
- `frontend/` (React web app)
- MySQL migrations / `DATABASE_URL` / SMTP configuration

---

## Features

- **Dashboard** — Monthly summary (income, expenses, balance), month navigation, tabbed views
- **Expenses** — Categories, payment source (cash / bank), descriptions, add / edit / delete
- **Income** — Monthly income entries with optional notes
- **Banks** — Multiple accounts, balances, delete accounts
- **Savings & SIPs** — Goals, linked banks, record SIP payments
- **Authentication** — Login / sign-up, JWT stored locally, auto-logout on `401`

For OTP-based sign-up flows and CSV export, use the **web app** in the backend repository; the mobile client uses the API endpoints implemented in `lib/services/api_service.dart`.

---

## Prerequisites

Install on your development machine:

1. **[Flutter SDK](https://docs.flutter.dev/get-started/install)** 3.0+ (`flutter doctor` should pass for your target platforms)
2. **Android Studio** (Android SDK + emulator) and/or **Xcode** (macOS, for iOS)
3. **Backend running** — follow [Getting started in the Trackify repo](https://github.com/Siddhesh9022/Trackify#getting-started):
   - Python 3.10+, MySQL 8.x, Node.js 18+ (for web only)
   - `backend/.env` with `DATABASE_URL` and SMTP settings
   - Backend listening on **port 8000** (default)

---

## Getting started (step by step)

### Step 1 — Clone this mobile repository

```bash
git clone <your-mobile-repo-url>
cd Trackify
```

### Step 2 — Clone and start the backend (required)

In a **separate** folder:

```bash
git clone https://github.com/Siddhesh9022/Trackify.git
cd Trackify
```

Then follow the backend README:

1. Create MySQL database: `CREATE DATABASE Money_Track;`
2. Copy `backend/.env.example` → `backend/.env` and fill in database + Gmail App Password for OTP
3. Start API:

```bash
cd backend
pip install -r requirements.txt
python main.py
```

Confirm: [http://localhost:8000/](http://localhost:8000/) returns a running status JSON.  
Interactive API docs: [http://localhost:8000/docs](http://localhost:8000/docs)

*(Optional)* Start the web UI from the same repo: `cd frontend && npm install && npm run dev` → [http://localhost:5173](http://localhost:5173)

### Step 3 — Install Flutter dependencies

```bash
cd Trackify   # mobile repo root
flutter pub get
```

### Step 4 — Point the app at your backend

Edit `lib/services/api_service.dart` and set `baseUrl` (see [Configure the API base URL](#configure-the-api-base-url)).

### Step 5 — Run on a device or emulator

```bash
flutter devices
flutter run
```

Examples:

```bash
flutter run -d android
flutter run -d ios
```

### Step 6 — Sign in and use the app

1. Open the app → **Login** or **Sign Up**
2. Ensure the backend is reachable from the device (same Wi‑Fi, correct IP)
3. Use the dashboard tabs to add expenses, income, banks, and savings

---

## Configure the API base URL

The API address is defined in `lib/services/api_service.dart`:

```dart
static const String baseUrl = 'http://192.168.0.101:8000';
```

| Where you run the app | Typical `baseUrl` |
|----------------------|-------------------|
| Same machine, desktop / web debug | `http://localhost:8000` |
| Android emulator | `http://10.0.2.2:8000` (maps to host `localhost`) |
| Physical phone / tablet | `http://<YOUR_PC_LAN_IP>:8000` (e.g. `192.168.0.101`) |
| Production | `https://your-api-domain.com` |

Replace the IP with your computer’s LAN address (`ipconfig` on Windows, `ifconfig` on macOS/Linux). The phone and PC must be on the **same network**, and port **8000** must be allowed through the firewall.

After changing `baseUrl`, hot restart or run `flutter run` again.

---

## Build for release

**Android APK**

```bash
flutter build apk --release
```

Output: `build/app/outputs/flutter-apk/app-release.apk`

**Android App Bundle (Play Store)**

```bash
flutter build appbundle --release
```

**iOS (macOS only)**

```bash
flutter build ios --release
```

Then archive and upload from Xcode.

---

## Project structure

```
Trackify/                          # Mobile repo (this project)
├── lib/
│   ├── main.dart                  # App entry, Provider setup, auth routing
│   ├── models/
│   │   └── app_models.dart        # User, Expense, Income, Bank, Saving, etc.
│   ├── services/
│   │   └── api_service.dart       # Dio client + REST endpoints
│   ├── providers/
│   │   ├── auth_provider.dart     # Login, signup, session
│   │   └── dashboard_provider.dart
│   ├── screens/
│   │   ├── login_screen.dart
│   │   ├── signup_page.dart
│   │   ├── dashboard_screen.dart
│   │   ├── add_edit_expense_screen.dart
│   │   ├── add_edit_income_screen.dart
│   │   ├── add_bank_screen.dart
│   │   └── add_edit_saving_screen.dart
│   ├── widgets/                   # Summary cards, list tiles, etc.
│   └── theme/
│       └── app_theme.dart
├── android/                       # applicationId: com.example.money_tracker
├── ios/
├── assets/
├── pubspec.yaml
├── QUICK_START.md
└── README.md
```

---

## How the app connects to the backend

1. **Login / signup** — `POST /auth/login`, `POST /auth/signup`; JWT saved as `access_token` in `SharedPreferences`.
2. **Authenticated requests** — Dio interceptor adds `Authorization: Bearer <token>`.
3. **Session expiry** — HTTP `401` triggers logout in the interceptor.
4. **Data** — Expenses, income, banks, savings, and summary endpoints are called from `ApiService` and exposed via `DashboardProvider`.

For the **canonical API list** (including OTP auth routes used by the web app), see the [API overview](https://github.com/Siddhesh9022/Trackify#api-overview) in the backend repository.

---

## Troubleshooting

| Problem | What to try |
|---------|-------------|
| Network error / connection refused | Backend running? Correct `baseUrl`? On a real device, use LAN IP, not `localhost`. |
| Android emulator cannot reach API | Use `http://10.0.2.2:8000` instead of `localhost`. |
| Login works on web but not mobile | Compare `baseUrl` with backend host; check firewall on port 8000. |
| `401` after some time | Token expired; log in again. |
| Flutter build issues | `flutter clean && flutter pub get` |
| Backend env errors | Copy `backend/.env.example` → `.env` in the **[Trackify repo](https://github.com/Siddhesh9022/Trackify)** |

---

## Related documentation

| Document | Location |
|----------|----------|
| Backend setup, MySQL, SMTP, web app | [github.com/Siddhesh9022/Trackify](https://github.com/Siddhesh9022/Trackify) |
| Short mobile dev guide | [QUICK_START.md](./QUICK_START.md) |

---

## License

This project is intended for personal and educational use. The backend and web application are maintained in the [Trackify](https://github.com/Siddhesh9022/Trackify) repository.
