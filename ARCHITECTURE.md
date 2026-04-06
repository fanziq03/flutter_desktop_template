# 🏗️ Architecture Guide

This project follows a **Feature-Based MVVM Architecture** with **3 Clear Layers** per feature,
powered by **Cubit** for state management.

---

## 📁 Folder Structure Overview

```
lib/
├── app/                    → App-level configuration (entry, deps, routing)
├── core/                   → Pure infrastructure (no UI here!)
├── shared/                 → Reusable UI (theme, widgets used across features)
├── features/               → Feature modules (the bulk of your code)
│   └── <feature>/
│       ├── data/           → DATA LAYER
│       ├── logic/          → LOGIC LAYER
│       └── presentation/   → PRESENTATION LAYER
└── main.dart               → Entry point
```

---

## 🧱 The 3 Layers Explained

Each feature can have up to 3 layers. Think of them as floors in a building:

### 1. Presentation Layer (`presentation/`)
**What lives here**: Pages (full screens) and Widgets (small reusable pieces).

```dart
// presentation/pages/login_page.dart
class LoginPage extends StatelessWidget {
  // Reads state from Cubit and displays UI
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        // Build your UI based on state
      },
    );
  }
}
```

**Rules:**
- ✅ Builds UI based on Cubit state
- ✅ Calls Cubit methods for user actions
- ❌ NEVER makes API calls directly
- ❌ NEVER contains business logic

---

### 2. Logic Layer (`logic/`)
**What lives here**: Cubits and their State classes. This IS your ViewModel.

```dart
// logic/auth_cubit.dart
class AuthCubit extends Cubit<AuthState> {
  final AuthRepository _repository;
  
  AuthCubit(this._repository) : super(AuthState.initial());

  Future<void> login(String email, String password) async {
    emit(state.copyWith(isLoading: true));
    final user = await _repository.login(email, password);
    emit(state.copyWith(isLoading: false, user: user));
  }
}
```

```dart
// logic/auth_state.dart
class AuthState extends Equatable {
  final bool isLoading;
  final UserModel? user;
  
  AuthState copyWith({bool? isLoading, UserModel? user}) { ... }
}
```

**Rules:**
- ✅ Receives events from Presentation
- ✅ Calls Repository for data
- ✅ Emits new states
- ❌ NEVER imports Flutter widgets
- ❌ NEVER knows about the UI

---

### 3. Data Layer (`data/`)
**What lives here**: Models, Repositories, and Services.

```
data/
├── models/         → Data classes (what the data looks like)
├── repositories/   → Single source of truth (decides WHERE to get data)
└── services/       → Raw API/DB calls (http, Firebase, SQLite, etc.)
```

**The flow:**
```
Service → Repository → Cubit → UI
(raw data)  (clean data)  (state)  (pixels)
```

**Rules:**
- ✅ Repository is the ONLY thing Cubit talks to
- ✅ Service handles raw HTTP/DB calls
- ❌ NEVER imports Flutter
- ❌ NEVER knows about Cubits or UI

---

## 🆕 How to Add a New Feature

1. Create the folder: `lib/features/your_feature/`
2. Add the 3 layers:
```
lib/features/your_feature/
├── data/
│   ├── models/
│   │   └── your_model.dart
│   ├── repositories/
│   │   └── your_repository.dart
│   └── services/
│       └── your_service.dart
├── logic/
│   ├── your_cubit.dart
│   └── your_state.dart
└── presentation/
    ├── pages/
    │   └── your_page.dart
    └── widgets/
        └── your_widget.dart
```

3. If the Cubit is **global** (needed everywhere), register it in `app/app_dependencies.dart`
4. If the Cubit is **local** (only for this page), use `BlocProvider` inside the page itself

---

## 🔑 Key Directories

| Directory | Purpose | Example |
|-----------|---------|---------|
| `app/` | App config, routing, dependency injection | `app.dart`, `app_dependencies.dart` |
| `core/` | Constants, services, utilities (NO UI) | `app_colors.dart`, `toast_service.dart` |
| `shared/` | Theme + widgets reused across features | `app_card.dart`, `app_theme.dart` |
| `features/` | All feature code, organized by feature | `auth/`, `dashboard/`, etc. |

---

## ❓ FAQ

**Q: Where do I put a widget used by multiple features?**  
A: `lib/shared/widgets/`

**Q: Where do I put a new API service?**  
A: Inside the feature's `data/services/` folder

**Q: Where do I add a new Cubit?**  
A: Inside the feature's `logic/` folder

**Q: Global Cubit vs Local Cubit?**  
A: If the state is needed app-wide (like auth, theme), register it in `app_dependencies.dart`.
   If it's only for one page, create it with `BlocProvider` inside that page.
