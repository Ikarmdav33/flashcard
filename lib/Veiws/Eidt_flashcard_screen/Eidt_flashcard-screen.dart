import 'package:flashcard/Veiws/Eidt_flashcard_screen/storage_services.dart';
import 'package:flutter/material.dart';
import '../../model/flashcard_model.dart';
import '../models/flashcard_model.dart';
import '../services/storage_service.dart';

class EditFlashcardScreen extends StatelessWidget {
  final int index;
  final Flashcard card;

  EditFlashcardScreen({required this.index, required this.card});

  @override
  Widget build(BuildContext context) {
    final TextEditingController questionController =
    TextEditingController(text: card.question);
    final TextEditingController answerController =
    TextEditingController(text: card.answer);

    return Scaffold(
      appBar: AppBar(title: Text("Edit Flashcard")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: questionController,
              decoration: InputDecoration(labelText: "Question"),
            ),
            TextField(
              controller: answerController,
              decoration: InputDecoration(labelText: "Answer"),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                StorageService.updateFlashcard(
                  index,
                  Flashcard(
                    question: questionController.text,
                    answer: answerController.text,
                  ),
                );
                Navigator.pop(context);
              },
              child: Text("Update"),
            )
          ],
        ),
      ),
    );
  }
}