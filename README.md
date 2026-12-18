# Events Tracker

A Flutter-based mobile application for discovering events across different categories and cities. The project combines a Flutter frontend, a Python REST API, and Supabase authentication, database, and storage.

Built as a hands-on project to learn mobile application development, backend architecture, REST API integration, authentication, and cloud deployment.

## Features

- User registration and email/password authentication
- Sign in with Google using Supabase Auth
- Persistent login sessions and logout
- Home screen with event categories, trending events, and bottom navigation
- Category-based event listings fetched through a REST API
- Event data stored in PostgreSQL
- Event images hosted in Supabase Storage
- FastAPI endpoints for filtering events by city and category, and retrieving events by ID
- Cloud-hosted backend accessible independently of the development machine

## Tech Stack

| Layer | Technology |
| --- | --- |
| Mobile frontend | Flutter, Dart |
| Backend | Python, FastAPI, Uvicorn |
| Database | Supabase (PostgreSQL) |
| Authentication | Supabase Auth, Google OAuth |
| Image storage | Supabase Storage |
| API communication | HTTP, JSON |
| Backend hosting | Render |
| Version control | Git, GitHub |

## Architecture

```mermaid
flowchart TD
    A[Flutter Mobile Application] -->|HTTPS REST API| B[FastAPI Backend on Render]
    B -->|Database queries| C[Supabase PostgreSQL]
    A -->|Email and Google sign-in| D[Supabase Auth]
    A -->|Event image URLs| E[Supabase Storage]
```

The backend retrieves event records from Supabase and returns JSON responses to Flutter. The frontend converts these responses into event models and displays them in reusable widgets. Authentication is handled separately through Supabase Auth.

## Project Structure

```text
FlutterApp/
├── android/
├── ios/
├── assets/
│   └── images/
├── lib/
│   ├── models/
│   │   └── event.dart
│   ├── screens/
│   ├── services/
│   │   ├── auth_service.dart
│   │   └── event_service.dart
│   ├── widgets/
│   └── main.dart
├── backend/
│   ├── app/
│   │   ├── main.py
│   │   └── database.py
│   ├── .env.example
│   └── requirements.txt
├── .env.example
├── .gitignore
├── pubspec.yaml
└── README.md
```

## API Reference

Base URL: [https://flutterapp-apye.onrender.com](https://flutterapp-apye.onrender.com)

Interactive API documentation: [Swagger UI](https://flutterapp-apye.onrender.com/docs)

| Method | Endpoint | Description |
| --- | --- | --- |
| GET | `/` | Check if the backend is running |
| GET | `/events` | Get all events |
| GET | `/events?category=Music` | Filter events by category |
| GET | `/events?city=Mumbai` | Filter events by city |
| GET | `/events?city=Mumbai&category=Music` | Combine city and category filters |
| GET | `/events/{event_id}` | Get a specific event by its ID |

Example request:

```bash
curl "https://flutterapp-apye.onrender.com/events?category=Music"
```

> The backend uses Render's free hosting plan. The first request after inactivity may be delayed while the service starts.

## Getting Started

### Prerequisites

- Flutter SDK and Dart
- Python 3.13 (the version used during development)
- Git
- A Supabase project configured with an `events` table, appropriate read policies, and event image storage
- Android SDK and an Android device or emulator

To use Google sign-in with your own Supabase project, configure the Google OAuth provider and the application's redirect URLs.

### 1. Clone the repository

```bash
git clone https://github.com/jal-mehta-coder/FlutterApp.git
cd FlutterApp
```

### 2. Configure and run the backend

From the repository root, open PowerShell:

```powershell
cd backend
python -m venv .venv
.\.venv\Scripts\Activate.ps1
python -m pip install -r requirements.txt
Copy-Item .env.example .env
```

Set the following values in `backend/.env`:

```dotenv
SUPABASE_URL=https://your-project.supabase.co
SUPABASE_PUBLISHABLE_KEY=your-publishable-key
```

Start the development server:

```powershell
uvicorn app.main:app --reload --host 0.0.0.0 --port 8000
```

Local API documentation: http://127.0.0.1:8000/docs

### 3. Configure and run the Flutter frontend

Open a separate terminal in the repository root:

```powershell
flutter pub get
Copy-Item .env.example .env
```

Update the root `.env` file:

```dotenv
SUPABASE_URL=https://your-project.supabase.co
SUPABASE_PUBLISHABLE_KEY=your-publishable-key
API_BASE_URL=https://flutterapp-apye.onrender.com
```

To connect to a local backend from the Android emulator, use `http://10.0.2.2:8000`. For a physical phone, use the development computer's reachable Wi-Fi IP address and ensure both devices can communicate. The deployed HTTPS URL does not require the phone and computer to share a network.

Run the application:

```powershell
flutter run --dart-define=API_BASE_URL=https://flutterapp-apye.onrender.com
```

### 4. Build the Android APK

```powershell
flutter build apk --debug --dart-define=API_BASE_URL=https://flutterapp-apye.onrender.com
```

With USB debugging enabled and ADB available, install the APK:

```powershell
adb install -r ".\build\app\outputs\flutter-apk\app-debug.apk"
```

## Deploying the Backend

The FastAPI backend is deployed as a Render Web Service with the following configuration:

| Setting | Value |
| --- | --- |
| Runtime | Python |
| Branch | main |
| Root directory | `backend` |
| Build command | `pip install -r requirements.txt` |
| Start command | `uvicorn app.main:app --host 0.0.0.0 --port $PORT` |

Add `SUPABASE_URL` and `SUPABASE_PUBLISHABLE_KEY` in the Render environment variables dashboard.

## Security and Configuration

- Local `.env` files and Python virtual environments should not be committed to Git.
- Use `.env.example` to document configuration variables without including actual credentials.
- Flutter configuration can be extracted from the compiled APK; only client-safe keys belong there.
- Keep privileged database keys, OAuth client secrets, and future external API secrets on the server.
- Configure Supabase Row Level Security (RLS) policies to control access to database records.

## Current Status and Roadmap

The application currently retrieves event records maintained in Supabase through the deployed backend. Automatic ingestion of real-world event listings is planned, not yet implemented.

- [x] Flutter frontend and navigation
- [x] Email and Google authentication
- [x] Supabase database and image storage
- [x] FastAPI REST endpoints
- [x] Backend deployment on Render
- [ ] External event API integration and automated event synchronization
- [ ] Individual event detail screens
- [ ] Saved events and favourites
- [ ] Search and location-based discovery
- [ ] Automatic retries and offline caching
- [ ] Personalized recommendations and notifications

## Author

**Jal Mehta**

[GitHub — jal-mehta-coder](https://github.com/jal-mehta-coder)

This project is under active development.
