import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/flashcard.dart';

class StorageService {
  static const _storageKey = 'flashcards';

  Future<List<Flashcard>> loadFlashcards() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_storageKey);

    if (jsonString == null) {
      final defaults = _defaultFlashcards();
      await saveFlashcards(defaults);
      return defaults;
    }

    final List<dynamic> decoded = jsonDecode(jsonString);
    return decoded
        .map((e) => Flashcard.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveFlashcards(List<Flashcard> flashcards) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = jsonEncode(flashcards.map((f) => f.toJson()).toList());
    await prefs.setString(_storageKey, jsonString);
  }

  List<Flashcard> _defaultFlashcards() {
    return [
      Flashcard(
        id: '1',
        question: 'What is the capital of France?',
        answer: 'Paris',
      ),
      Flashcard(
        id: '2',
        question: 'What is 7 x 8?',
        answer: '56',
      ),
      Flashcard(
        id: '3',
        question: 'Who wrote "Romeo and Juliet"?',
        answer: 'William Shakespeare',
      ),
    ];
  }
}
