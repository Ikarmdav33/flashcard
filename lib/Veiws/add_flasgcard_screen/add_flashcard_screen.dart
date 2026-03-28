import 'package:flutter/material.dart';
import '../../model/flashcard_model.dart';
import '../Eidt_flashcard_screen/storage_services.dart';

class AddFlashcardScreen extends StatelessWidget {
  final TextEditingController questionController =
  TextEditingController();
  final TextEditingController answerController =
  TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.greenAccent,
      appBar: AppBar(title: Text("Add Flashcard")),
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
                StorageService.addFlashcard(
                  Flashcard(
                    question: questionController.text,
                    answer: answerController.text,
                  ),
                );
                Navigator.pop(context);
              },
              child: Text("Save"),
            )
          ],
        ),
      ),
    );
  }
}