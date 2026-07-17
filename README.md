# BridgeALU

#Demo Video: https://youtu.be/F3E57fMa1yk 


A Flutter mobile application connecting ALU students seeking internship experience with student-led startups within the ALU ecosystem.

Startups post internship opportunities; students discover, search, and apply for them — with real-time updates and application status tracking.

**Course:** Mobile Application Development — Formative Assignment 2
**Author:** Nazira Umucyo

## Features

- Email/password authentication with role selection (Student / Startup)
- Role-based routing: students land on the opportunity feed, startups on their dashboard
- Startups post, manage, and delete internship opportunities
- Students browse a live feed, search by title/category/startup, and view startup profiles
- Application submission with a motivation message
- Application tracking with real-time status badges (pending / accepted / rejected)
- Startups review applicants and accept or reject them
- Loading, empty, and error states across all screens

## Tech stack

- **Flutter** (Material 3)
- **Firebase Authentication** — identity and sessions
- **Cloud Firestore** — data with real-time snapshot streams
- **Riverpod** — state management (StateNotifier, StreamProvider, computed providers)

## Architecture

Layered, with strict separation of concerns:

Screens & Widgets → Riverpod Providers → Services → Firebase

Screens never call Firebase directly. Only the three service classes (`AuthService`, `OpportunityService`, `ApplicationService`) touch the SDK, so the backend could be swapped without changing any UI code.

Folder structure:

- `lib/models/` — data classes with fromMap/toMap (Firestore serialization)
- `lib/services/` — all Firebase operations
- `lib/providers/` — Riverpod state (auth, opportunities, applications, search)
- `lib/screens/` — auth, student, and startup screens
- `lib/widgets/` — reusable components (opportunity card)

## Firestore collections

| Collection      | Purpose                                                  |
|-----------------|----------------------------------------------------------|
| `users`         | Profiles with role and startup verification flag         |
| `opportunities` | Posted roles (denormalised startup name for fast reads)  |
| `applications`  | Student applications with status                         |

## Running the project

1. `flutter pub get`
2. Requires a Firebase project with Authentication (Email/Password) and Firestore enabled; config is generated via `flutterfire configure`
3. `flutter run` on an Android emulator or device
