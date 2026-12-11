<div align="center">

# 🏠 Rahal (رحّال)

### Safe, verified housing for university students, patients' companions & expatriates in Egypt

**سكنك الآمن في مصر بالضمان المالي والعقد الموثّق**

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3-0175C2?logo=dart&logoColor=white)
![State](https://img.shields.io/badge/State-Cubit%20(flutter__bloc)-6A1B9A)
![Platforms](https://img.shields.io/badge/Platforms-Android%20%7C%20Web%20%7C%20Windows-2E7D32)
![RTL](https://img.shields.io/badge/UI-Arabic%20RTL-F57C00)
![Type](https://img.shields.io/badge/University-Graduation%20Project-B71C1C)

</div>

---

## 🎓 About the Project

**Rahal** is a **university graduation project**: a cross-platform, Arabic-first (RTL) Flutter application that helps people find **safe, verified housing and short stays** near Egyptian universities and hospitals.

It covers the full rental journey: KYC identity verification, map-based discovery, atomic bookings with **escrow wallet** protection, digital rental contracts (PDF), **QR / OTP check-in handover**, disputes with evidence, and a complete **admin governance** dashboard.

> **رحّال** مشروع تخرج جامعي: تطبيق Flutter عربي بالكامل يساعد الطلاب ومرافقي المرضى والمغتربين على إيجاد سكن آمن وموثّق، بداية من توثيق الهوية والبحث على الخريطة، مروراً بالحجز بالضمان المالي والعقد الرقمي والاستلام بـ QR، ووصولاً للنزاعات ولوحة الإدارة.

---

## ✨ Key Features

| Role | Features |
|---|---|
| 🎒 **Guest** (Student / Expat) | Email/phone & Google Sign-In · National-ID KYC wizard · Smart search & 500 m privacy safe-zone map · Pre-booking inquiries · Booking requests with coupons · Escrow wallet & top-ups · Digital contract PDF · QR check-in / check-out · Disputes with photo evidence · Notifications |
| 🏘️ **Host** (Property Owner) | Add / edit / pause listings with GPS & media · Availability calendar · Approve / reject requests · Active-stay hub & sanitized chat · Earnings & withdrawals |
| 🛡️ **Admin** (Governance) | Executive KPIs · Unified search · 360° user dossier · 4 tiers & 8 RBAC permissions · Listing moderation · Treasury, deposits & payouts · Dispute arbitration · SHA-256 file verification · Coupons · Audit log |

---

## 📸 Screenshots

<div align="center">

| Login | Home | Map Discovery | Property Details |
|:---:|:---:|:---:|:---:|
| <img src="docs/walkthrough_screenshots/01_login_screen.png" width="190"/> | <img src="docs/walkthrough_screenshots/04_guest_home_listings.png" width="190"/> | <img src="docs/walkthrough_screenshots/05_map_discovery.png" width="190"/> | <img src="docs/walkthrough_screenshots/06_property_details.png" width="190"/> |

| Booking Request | Wallet | QR Handover | Admin Dashboard |
|:---:|:---:|:---:|:---:|
| <img src="docs/walkthrough_screenshots/08_booking_request.png" width="190"/> | <img src="docs/walkthrough_screenshots/11_guest_wallet.png" width="190"/> | <img src="docs/walkthrough_screenshots/20_qr_handover.png" width="190"/> | <img src="docs/walkthrough_screenshots/21_admin_dashboard.png" width="190"/> |

</div>

📖 Full illustrated walkthrough (35 screenshots): [`docs/RAHAL_COMPLETE_VISUAL_WALKTHROUGH.md`](docs/RAHAL_COMPLETE_VISUAL_WALKTHROUGH.md)

---

## 🧱 Architecture

Feature-first **Clean Architecture**: a shared `core/` layer plus **6 balanced feature modules**, each split into `data → logic → presentation`.

```text
flutter_rahal/rahal/lib/
├── main.dart                       # Entry point, Firebase bootstrap, global BLoC providers
├── firebase_options.dart           # Sanitized template (values injected via --dart-define)
├── core/
│   ├── config/                     # Firebase bootstrap (skips gracefully when unconfigured)
│   ├── guards/                     # Role-based access control (RoleGuard)
│   ├── network/                    # DioClient, ApiConstants, Auth & Error interceptors
│   ├── routing/                    # Centralized AppRouter
│   ├── storage/                    # CacheHelper (secure storage & shared preferences)
│   ├── theme/                      # AppTheme (Arabic RTL design system)
│   ├── utils/                      # Helpers & cross-platform file saver (IO / Web)
│   └── widgets/                    # MainLayout, map, QR, video player, shared UI kit
└── modules/
    ├── auth_kyc_notifications/     # Auth, profile, KYC, notifications
    ├── properties_discovery/       # Home, unified search, safe-zone map, property details
    ├── bookings_engine/            # Booking requests, coupons, my bookings
    ├── host_contracts_handover/    # Host listings, contracts, active stay, QR handover
    ├── wallet_disputes_verify/     # Wallet, disputes, SHA-256 verification center
    └── admin_governance/           # Admin dashboard, RBAC, user dossier, audit
```

| Layer | Responsibility |
|---|---|
| `data/` | Models (`fromJson` / `toJson`) and repositories talking to the REST API through `DioClient` |
| `logic/` | Cubits & immutable states: *Initial · Loading · Success · Empty · Error* |
| `presentation/` | Arabic RTL screens & widgets consuming states via `BlocBuilder` / `BlocConsumer` |

---

## 🛠️ Tech Stack

| Category | Packages & Tools |
|---|---|
| Framework | Flutter (Dart 3), Material 3, Arabic RTL |
| State management | `flutter_bloc` (Cubit) |
| Networking & auth | `dio` (interceptors), `firebase_core`, `firebase_auth`, `google_sign_in` |
| Storage | `flutter_secure_storage`, `shared_preferences` |
| Maps & location | `flutter_map` (OpenStreetMap), `latlong2`, `geolocator` |
| UI & media | `google_fonts`, `lucide_icons_flutter`, `shimmer`, `image_picker`, `video_player` |
| QR & files | `qr_flutter`, `mobile_scanner`, `path_provider`, `open_filex`, `share_plus`, `url_launcher` |

---

## 🚀 Getting Started

**Prerequisites:** Flutter SDK 3.x (Dart `^3.13.5`) and an Android emulator/device, Chrome, or Windows desktop.

```bash
cd flutter_rahal/rahal
flutter pub get
flutter run                                   # uses the configured hosted API
# or point the app to another backend:
flutter run --dart-define=API_BASE_URL=http://localhost:3000/api/v1
```

On Windows you can also use the interactive launcher [`run-rahal.bat`](run-rahal.bat) (Chrome / Android / Windows).

**Optional – Firebase (Google Sign-In):** the repository ships with a sanitized `firebase_options.dart`. Provide your own values via `--dart-define=FIREBASE_*` or `flutterfire configure`. Without them, Firebase is skipped and email/password login still works.

---

## 📚 Project & Discussion Documentation

The [`00_PROJECT_COMPLETE_ENCYCLOPEDIA/`](00_PROJECT_COMPLETE_ENCYCLOPEDIA/00_START_HERE_ROADMAP.md) folder contains the full documentation prepared for the graduation discussion (in Arabic):

| # | Document |
|---|---|
| 00 | [Start-here roadmap & team module split](00_PROJECT_COMPLETE_ENCYCLOPEDIA/00_START_HERE_ROADMAP.md) |
| 01 | [Story, setup & demo scenario](00_PROJECT_COMPLETE_ENCYCLOPEDIA/01_STORY_SETUP_AND_DEMO.md) |
| 02 | [Architecture & tech stack](00_PROJECT_COMPLETE_ENCYCLOPEDIA/02_ARCHITECTURE_AND_TECH_STACK.md) |
| 03 | [Flutter complete guide](00_PROJECT_COMPLETE_ENCYCLOPEDIA/03_FLUTTER_COMPLETE_GUIDE.md) |
| 04 | [Backend & database guide](00_PROJECT_COMPLETE_ENCYCLOPEDIA/04_BACKEND_AND_DATABASE_GUIDE.md) |
| 05 | [API reference](00_PROJECT_COMPLETE_ENCYCLOPEDIA/05_API_REFERENCE_122_ENDPOINTS.md) |
| 06 | [Security journeys & tests](00_PROJECT_COMPLETE_ENCYCLOPEDIA/06_SECURITY_JOURNEYS_AND_TESTS.md) |
| 07 | [Viva Q&A bank & pitch](00_PROJECT_COMPLETE_ENCYCLOPEDIA/07_VIVA_QA_BANK_AND_PITCH.md) |
| 08 | [Editing & debugging guide](00_PROJECT_COMPLETE_ENCYCLOPEDIA/08_EDITING_AND_DEBUGGING_GUIDE.md) |

UML & architecture diagrams: [`00_PROJECT_COMPLETE_ENCYCLOPEDIA/diagrams/`](00_PROJECT_COMPLETE_ENCYCLOPEDIA/diagrams/)

<div align="center">
<img src="00_PROJECT_COMPLETE_ENCYCLOPEDIA/diagrams/01_system_architecture.png" width="720" alt="System architecture"/>
</div>

---

## 🔐 Security Notes

- No API keys, Firebase project credentials, keystores, `.env` files or passwords are committed.
- `google-services.json`, `local.properties`, `.env.*` and signing files are excluded via `.gitignore`.
- Demo account passwords are intentionally **not** published; they are available on request.

---

<div align="center">

## ⚠️ Important Notice / تنبيه هام

# 🎓 هذا مشروع تخرج جامعي

# ملفات الـ Backend والـ API غير مُضمَّنة في هذا المستودع،
# لكنها موجودة وتعمل فعلياً.

# للتشغيل الكامل أو الوصول إليها، يُرجى التواصل معي عبر GitHub
# أو عن طريق الجامعة.

---

### This is a university graduation project.
### The Backend and API source code are **not included** in this repository, but they **exist and are fully working**.
### To run the full system or get access, please contact me on GitHub ([@d0s00](https://github.com/d0s00)) or through the university.

</div>
