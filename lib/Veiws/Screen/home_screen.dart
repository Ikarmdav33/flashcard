import 'package:flutter/material.dart';
import '../Eidt_flashcard_screen/Eidt_flashcard-screen.dart';
import '../Eidt_flashcard_screen/storage_services.dart';
import '../add_flasgcard_screen/add_flashcard_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;
  bool showAnswer = false;

  @override
  Widget build(BuildContext context) {
    final cards = StorageService.flashcards;

    if (cards.isEmpty) {
      return Scaffold(
        backgroundColor: Colors.teal,
        appBar: AppBar(title: Text("Flashcard App")),
        body: Center(child: Text("No Flashcards Available")),
        floatingActionButton: FloatingActionButton(
          onPressed: () async {
            await Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => AddFlashcardScreen()),
            );
            setState(() {});
          },
          child: Icon(Icons.add),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text("Flashcard App")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Card(
              elevation: 5,
              child: Container(
                height: 200,
                alignment: Alignment.center,
                padding: EdgeInsets.all(16),
                child: Text(
                  showAnswer
                      ? cards[currentIndex].answer
                      : cards[currentIndex].question,
                  style: TextStyle(fontSize: 20),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  showAnswer = !showAnswer;
                });
              },
              child: Text("Show Answer"),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                ElevatedButton(
                  onPressed: currentIndex > 0
                      ? () {
                    setState(() {
                      currentIndex--;
                      showAnswer = false;
                    });
                  }
                      : null,
                  child: Text("Previous"),
                ),
              ],
            ),
            SizedBox(height: 20,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: currentIndex < cards.length - 1
                      ? () {
                    setState(() {
                      currentIndex++;
                      showAnswer = false;
                    });
                  }
                      : null,
                  child: Text("Next"),
                ),
              ],
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => EditFlashcardScreen(
                          index: currentIndex,
                          card: cards[currentIndex],
                        ),
                      ),
                    );
                    setState(() {});
                  },
                  child: Text("Edit"),
                ),

              ],
            ),
            SizedBox(height: 20,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      StorageService.deleteFlashcard(currentIndex);
                      if (currentIndex > 0) currentIndex--;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red),
                  child: Text("Delete"),
                ),
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddFlashcardScreen()),
          );
          setState(() {});
        },
        child: Icon(Icons.add),
      ),
    );
  }
}