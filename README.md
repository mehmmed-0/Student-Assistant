# Student Assistant App

A Flutter-based smart university application designed to support students by providing AI-powered assistance and easy access to essential university resources.

## App Screenshots

### Home Screen
![Student Assistant Home Screen](home_screen.png)

### AI Assistant Chat
![Student Assistant AI Chat](ai_assistant_chat.png)

## Main Features

- AI-powered chat for university regulation questions in Arabic and English.
- User authentication with login and registration.
- Per-message translation through the backend.
- Encrypted local chat history and application settings.
- Suggested starter questions.
- Full university regulations reference.
- Regulation search functionality.
- Student-focused sections for courses, events, and graduate reviews.

## Project Structure

```text
student_assistant/
├── lib/
│   ├── main.dart
│   ├── home_page.dart
│   ├── welcome_screen.dart
│   ├── login_page.dart
│   ├── create_account_screen.dart
│   ├── forgot_password_screen.dart
│   ├── courses_page.dart
│   ├── events_page.dart
│   ├── reviews_page.dart
│   ├── custom_dialog.dart
│   ├── custom_toast.dart
│   ├── app/
│   ├── features/
│   └── services/
├── assets/
├── backend/
├── home_screen.png
├── ai_assistant_chat.png
└── pubspec.yaml
```

## Run the Flutter App

Install the dependencies:

```bash
flutter pub get
```

Run the application:

```bash
flutter run
```

To connect the application to a specific backend host:

```bash
flutter run --dart-define=AI_CHAT_API_BASE_URL=http://YOUR_HOST:8000
```

### Default Backend URLs

- Web: `http://localhost:8000`
- Android Emulator: `http://10.0.2.2:8000`
- Other platforms: `http://127.0.0.1:8000`

The application checks backend availability using `GET /public/health` without authentication.

### Release Build

For production release builds, use HTTPS:

```bash
flutter build apk --dart-define=AI_CHAT_API_BASE_URL=https://api.example.com
```

## Main AI Runtime Flow

- `lib/services/ai_chat_page.dart` – Chat interface, history, suggestions, references, feedback, and translation.
- `lib/features/ai_assistant/data/remote/assistant_api_client.dart` – Authenticated backend API client for chat, search, feedback, and translation.
- `lib/features/auth/data/remote/auth_api_client.dart` – Backend authentication client for registration, login, and token refresh.
- `lib/app/app_settings_store.dart` – Encrypted application settings and persisted authentication session state.

## Backend

The backend is located in:

```text
backend/
```

The official backend runtime requires **Python 3.13.x**.

To create and activate the backend environment on Windows:

```powershell
cd backend
py -3.13 -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
```

For backend API documentation and startup instructions, see `backend/README.md`.

For deployment requirements, see `RELEASE_CHECKLIST.md`.

## Notification System

The production notification system includes:

- Paginated in-app notifications feed.
- Stable read and unread state.
- Encrypted local notification feed cache.
- Notification preferences.
- Typed deep-link routing.
- Firebase Cloud Messaging (FCM) lifecycle hooks.

For implementation details, Firebase/FCM setup, deep-link contracts, and manual QA procedures, see:

- `NOTIFICATIONS_RELEASE.md`
