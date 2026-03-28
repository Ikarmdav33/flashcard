import '../../model/flashcard_model.dart';

class StorageService {
  static List<Flashcard> flashcards = [
    Flashcard(
      question: "What is Flutter?",
      answer: "Flutter is a UI toolkit by Google.",
    ),
    Flashcard(
      question: "What is Dart?",
      answer: "Dart is a programming language.",
    ),
  ];

  static void addFlashcard(Flashcard card) {
    flashcards.add(card);
  }

  static void deleteFlashcard(int index) {
    flashcards.removeAt(index);
  }

  static void updateFlashcard(int index, Flashcard card) {
    flashcards[index] = card;
  }
}