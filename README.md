# Flutter Desktop Admin Template

A modern, clean, and responsive Admin Dashboard template built for Flutter Desktop (Windows). This project uses the **MVVM (Model-View-ViewModel)** architecture for clean code separation.

## 🚀 Getting Started

If you just cloned this repository, **you will see many red errors** in the code. This is normal because you haven't installed the packages yet.

### 1. Install Dependencies

Open your terminal (VS Code: `Ctrl + ~`) and run:

```bash
flutter pub get
```

This will download all the required packages (Provider, Charts, Toastification, etc.) and remove the red errors.

### 2. Run the App

To run the app in Debug mode on Windows:

```bash
flutter run -d windows
```

Or simply tap "Run" and "Run Without Debugging"

## 📂 Project Structure

This project organizes code by **Feature/Page** rather than type. This keeps related files (UI, Logic, Data) close together.

```
lib/
├── core/                      # Constants, Themes, and Global Utils
│   ├── global_widgets/        # Reusable widgets (AppCard, AppTextField)
│   ├── utils/                 # Helper logic (ToastService)
│   ├── constants.dart         # App Colors (Purple Brand)
│   ├── theme.dart             # Light & Dark Theme Logic
│   ├── app_initialization.dart # Config object
│   └── app_providers.dart     # Global Provider Injection
├── views/
│   ├── layout/                # The Main Shell
│   │   ├── viewmodels/        # Global Logic (MainViewModel)
│   │   ├── widgets/           # Layout-specific widgets (Sidebar, TopBar)
│   │   └── main_layout.dart
│   └── pages/                 # Individual Screens
│       ├── auth/              # Login Feature
│       ├── dashboard/         # Dashboard Feature
│       │   ├── models/        # Data Structures
│       │   ├── viewmodels/    # Business Logic
│       │   └── widgets/       # Page-specific Widgets
│       ├── users/             # User Management Feature
│       │   └── widgets/       # Table & Search Widgets
│       ├── analytics/         # Charts & Reports Feature
│       │   ├── models/        # Chart Data Models
│       │   ├── viewmodels/    # Analytics Logic
│       │   └── widgets/       # Chart Cards
│       └── settings/          # App Preferences Feature
└── main.dart                  # Entry Point
```

## 🛠️ Key Features & Packages

- **State Management:** `provider` (Global) & `ValueNotifier` (Local)
- **Charts:** `syncfusion_flutter_charts` for Revenue and Device usage visualization
- **Notifications:** `toastification` for success/error popups
- **Window Management:** `window_manager` to set minimum window size (900x600)
- **Local Storage:** `shared_preferences` to remember Dark Mode settings

## 🎨 Design Guidelines

- **Theme:** The app uses a Purple Brand color (`0xFF7367F0`)
- **Dark Mode:** Fully supported. Toggle it in the **Settings** page
- **Responsiveness:** The layouts use `Expanded`, `Flex`, and `Wrap` to adapt to different screen sizes without breaking

## ⚠️ Troubleshooting

**"MissingPluginException" on Windows?**

If you see an error about `window_manager` or plugins not found:

1. Stop the app completely (Red Square button)
2. Run: `flutter clean`
3. Run: `flutter pub get`
4. Run the app again

---

*Created by Fanziq*
