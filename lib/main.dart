import 'package:flutter/material.dart';
import 'Veiws/Screen/home_screen.dart';

void main() {
  runApp(FlashcardApp());
}

class FlashcardApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Ikram Khan",
      home: HomeScreen(),
    );
  }
}
