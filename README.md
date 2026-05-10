# ♟️ Chess Community - Flutter + Supabase + Clean Architecture

A production-ready Flutter application for managing chess tournaments and communities, built with Clean Architecture principles and the latest 2026 standards.

## 🚀 Quick Start

### Prerequisites
- Flutter SDK 3.19.0 or higher
- Dart SDK
- Supabase account and project

### Setup Instructions

#### 1. Install Dependencies
```bash
flutter pub get
```

#### 2. Configure Environment Variables
Create a `.env` file in the project root:

```env
SUPABASE_URL=https://hnxvyyjugoodsnvzhjxy.supabase.co
SUPABASE_ANON_KEY=your_public_anon_key_here
```

**⚠️ Important:** Do NOT commit `.env` to GitHub. It's already in `.gitignore`.

#### 3. Run the App
```bash
flutter run
```

## 📁 Project Structure

Clean Architecture with three main layers:

```
lib/
├── core/
│   ├── errors/          # Failure classes for error handling
│   ├── constants/       # App-wide constants
│   └── service_locator.dart  # Dependency Injection setup
├── data/
│   ├── datasources/     # Supabase API calls (Remote Data)
│   ├── models/          # JSON serializable data models
│   └── repositories/    # Repository implementations
├── domain/
│   ├── entities/        # Business logic entities
│   ├── repositories/    # Repository interfaces
│   └── usecases/        # Business logic (Use Cases)
├── presentation/
│   ├── cubits/          # State management (Flutter BLoC)
│   ├── pages/           # Full-screen widgets
│   └── widgets/         # Reusable UI components
└── main.dart            # App entry point & Initialization
```

## 🔐 Authentication Flow

### 1. **Initialization** (`main.dart`)
- Load `.env` environment variables
- Initialize Supabase with PKCE auth flow
- Setup Service Locator (Dependency Injection)
- Check current session before first frame

### 2. **Login**
```
User Input → LoginPage → AuthCubit.login() 
  → LoginUseCase → AuthRepository 
    → AuthRemoteDataSource (Supabase) 
      → Returns UserEntity → AuthCubit emits AuthAuthenticated
```

### 3. **Session Persistence**
- On app startup, `AuthCubit.checkSession()` verifies if user is logged in
- If session exists, navigate to `HomePage`
- If not, show `LoginPage`

## � Supabase Tables Required

Ensure these tables exist in your Supabase project:

### `profiles`
```sql
id (UUID, PK, FK to auth.users)
email (TEXT)
full_name (TEXT, nullable)
created_at (TIMESTAMP, DEFAULT: now())
```

### `communities`
```sql
id (UUID, PK)
name (TEXT)
slug (TEXT, UNIQUE)
owner_id (UUID, FK to profiles)
created_at (TIMESTAMP, DEFAULT: now())
```

### `community_members`
```sql
id (UUID, PK)
community_id (UUID, FK to communities)
user_id (UUID, FK to profiles)
role (TEXT) -- 'admin', 'member'
created_at (TIMESTAMP, DEFAULT: now())
```

### `tournaments`
```sql
id (UUID, PK)
community_id (UUID, FK to communities)
name (TEXT)
created_at (TIMESTAMP, DEFAULT: now())
```

### `teams`
```sql
id (UUID, PK)
tournament_id (UUID, FK to tournaments)
name (TEXT)
total_points (INT, DEFAULT: 0)
created_at (TIMESTAMP, DEFAULT: now())
```

### `individual_games`
```sql
id (UUID, PK)
tournament_id (UUID, FK to tournaments)
player_a_id (UUID, FK to profiles)
player_b_id (UUID, FK to profiles)
status (TEXT) -- 'pending', 'completed'
score_a (INT, nullable)
score_b (INT, nullable)
created_at (TIMESTAMP, DEFAULT: now())
```

## 🛠️ Core Technologies

| Layer | Tool | Version |
|-------|------|---------|
| Backend | Supabase | 2.6.0 |
| State Management | Flutter BLoC | 8.1.6 |
| Dependency Injection | GetIt | 7.7.0 |
| Functional Programming | Dartz | 0.10.1 |
| Data Modeling | Freezed | 2.5.2 |
| Serialization | JSON Serializable | 6.8.0 |
| Environment | flutter_dotenv | 5.1.0 |

## 🚦 Testing the Auth Flow

### Step 1: Start the App
```bash
flutter run
```

### Step 2: Create an Account
- Click "Sign up"
- Enter email, password, and full name
- Submit form

### Step 3: Verify Profile Created
- Check Supabase `profiles` table
- Confirm `id`, `email`, and `full_name` exist

### Step 4: Log Out & Log Back In
- Click logout
- Use the same credentials to log in
- App should restore session automatically

## 📝 Project Milestones

- [x] **Phase 1:** Clean Architecture scaffolding with Auth Cubit
- [x] **Phase 2:** Login/SignUp flow with Supabase integration
- [ ] **Phase 3:** Community creation and membership
- [ ] **Phase 4:** Tournament creation and team management
- [ ] **Phase 5:** Live leaderboard with real-time updates
- [ ] **Phase 6:** Match result submission and scoring

## 🐛 Debugging Tips

- **Enable Supabase Logs:**
  ```dart
  // In main.dart, after Supabase.initialize()
  Supabase.instance.client.removeAllChannels();
  ```

- **Clear Build Cache:**
  ```bash
  flutter clean && flutter pub get
  ```

- **Check Session State:**
  In `AuthCubit.checkSession()`, the cubit verifies the active session and navigates accordingly.

## 📚 Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Supabase Flutter SDK](https://supabase.com/docs/reference/flutter/introduction)
- [Clean Architecture Guide](https://resocoder.com/flutter-clean-architecture)
- [Flutter BLoC Library](https://bloclibrary.dev)
- [Dartz Functional Programming](https://pub.dev/packages/dartz)

---

**Created for Chess Community 2026**  
*Building the platform for competitive chess management with Clean Architecture.*
