# 📚 Flashcard Quiz App

A flashcard app for studying — built as part of my **App Development Internship at [CodeAlpha](https://www.codealpha.tech)** (Task 1).

The idea is simple: one question at a time, flip the card when you're ready to check yourself, and move on. No clutter, no distractions — just you and your flashcards.

## ✨ Features

- 🔄 Flip any card to reveal the answer, with a smooth 3D flip animation
- ⬅️➡️ Next / Previous buttons to move through your deck, with a slide transition between cards
- ✏️ Add, edit, and delete your own flashcards anytime
- 🌗 Light, dark, and system theme modes — your preference is remembered
- 💾 Your flashcards are saved locally, so they're still there the next time you open the app
- 🎬 A small animated splash screen on launch, because why not

## 🛠️ Built With

- [Flutter](https://flutter.dev) & Dart
- `shared_preferences` for local, on-device storage

No backend, no sign-up — everything lives on your device.

## 📂 Project Structure

```
lib/
├── main.dart                       # app entry point
├── models/
│   └── flashcard.dart               # Flashcard data model
├── services/
│   └── storage_service.dart         # saves/loads flashcards locally
├── theme/
│   ├── app_theme.dart                # light & dark theme definitions
│   └── theme_controller.dart         # remembers the user's theme choice
├── widgets/
│   └── flip_card.dart                # reusable flip animation
└── screens/
    ├── splash_screen.dart            # animated launch screen
    ├── home_screen.dart              # main study screen
    ├── manage_screen.dart            # list / add / edit / delete cards
    └── edit_flashcard_screen.dart    # the add/edit form
```

## 🚀 Getting Started

Make sure you have the [Flutter SDK](https://docs.flutter.dev/get-started/install) installed, then:

```bash
git clone https://github.com/Abdurrahman-Sudais/CodeAlpha_FlashcardQuizApp.git
cd CodeAlpha_FlashcardQuizApp
flutter pub get
flutter run
```

Pick a connected device, emulator, or run `flutter run -d chrome` to try it in a browser.

## 🧠 What I Learned

This task was a good excuse to get comfortable with a few things I hadn't built from scratch before:

- Building custom animations with `Transform`, `TweenAnimationBuilder`, and `AnimatedSwitcher` instead of relying on pre-built transitions
- Structuring a Flutter app into clear layers (models, services, screens, widgets) instead of cramming everything into one file
- Persisting simple data locally with `shared_preferences`
- Implementing a theme system that respects the user's saved preference instead of resetting on every launch

## 🙌 Acknowledgements

Thanks to [CodeAlpha](https://www.codealpha.tech) for the opportunity and the project brief that kicked this off.

---

**Author:** Abdurrahman Sudais
📎 [LinkedIn](linkedin.com/in/call-him-sudais) · [GitHub](https://github.com/Abdurrahman-Sudais)
