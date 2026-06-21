# Flashcard Quiz App — CodeAlpha Task 1

A simple, clean flashcard app for studying. Built with Flutter.

## Features
- Each card shows a question on the front; tap the card or "Show Answer" to flip to the answer, with a smooth 3D flip animation
- Next / Previous buttons slide cards in/out in the direction you're moving
- Light, dark, and system theme modes (toggle via the sun/moon icon, top right) — your choice is remembered
- An animated splash screen on launch
- Add, edit, and delete flashcards from the Manage screen (pencil icon, top right)
- Flashcards persist locally (shared_preferences), so they're still there next time you open the app

## Project structure
```
lib/
  main.dart                      # app entry point
  models/flashcard.dart          # Flashcard data model
  services/storage_service.dart  # local persistence (shared_preferences)
  theme/app_theme.dart           # light/dark ThemeData + smooth page transitions
  theme/theme_controller.dart    # persisted theme mode (light/dark/system)
  widgets/flip_card.dart         # reusable 3D flip animation
  screens/splash_screen.dart     # animated launch screen
  screens/home_screen.dart       # main study view
  screens/manage_screen.dart     # list + add/edit/delete
  screens/edit_flashcard_screen.dart  # add/edit form
```

## Running it locally
You'll need the Flutter SDK installed ([flutter.dev/get-started](https://flutter.dev/get-started)).

```bash
flutter pub get
flutter run
```

Pick any connected device, emulator, or Chrome when prompted. `flutter run -d chrome` also works if you just want to preview it in a browser.

## Submitting for CodeAlpha
1. Rename this folder / repo to `CodeAlpha_FlashcardQuizApp` (already matches their naming convention).
2. Push to GitHub: `git init && git add . && git commit -m "Flashcard quiz app" && git remote add origin <your-repo-url> && git push -u origin main`
3. Record a short walkthrough video, post it on LinkedIn tagging @CodeAlpha with your GitHub link.
4. Submit via the form shared in your WhatsApp group.

## Possible extensions (optional, if you want to go further)
- Categorize flashcards into decks/subjects
- Track which cards you've gotten right/wrong and resurface missed ones more often
- Shuffle mode
