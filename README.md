# Raitha Sethu

A production-style startup prototype for agriculture marketplace and payments.

## Workspace Structure

- `lib/`: Flutter application code
  - `main.dart`: Mobile app entry point
  - `admin_main.dart`: Web admin dashboard entry point
  - `app.dart`: Shared app root
  - `core/`: Theme, colors, typography, responsive helpers
  - `features/`: Auth, farmer, customer, shared, admin modules
  - `data/`: API placeholders and repositories
  - `models/`: Domain models
  - `providers/`: Riverpod providers
  - `routes/`: GoRouter definitions
  - `widgets/`: Reusable UI components

- `backend/`: Python Flask backend scaffold
  - `app.py`: Flask application entry point
  - `config.py`: App configuration
  - `database.py`: SQLAlchemy instance
  - `requirements.txt`: Python dependencies
  - `routes/`: API blueprints
  - `services/`: placeholder AI, blockchain, escrow, and upload services
  - `models/`: database models

## Features Included

- Authentication, onboarding, OTP, biometric UI
- Farmer and customer dashboards
- Marketplace, bid and escrow payment placeholders
- Blockchain and AI placeholder services
- Admin web dashboard separated from mobile app
- Clean Architecture with modular Flutter organization
- Material 3, Riverpod, GoRouter, responsive layout support

## Getting Started

### Flutter

```bash
flutter pub get
flutter run -t lib/main.dart
```

### Admin Web

```bash
flutter run -t lib/admin_main.dart -d chrome
```

### Backend

```bash
cd backend
pip install -r requirements.txt
python app.py
```
