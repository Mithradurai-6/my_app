import 'package:flutter/material.dart';

class RecipeSuggestionScreen extends StatelessWidget {
  const RecipeSuggestionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Recipe Suggestions"),
        backgroundColor: Colors.deepOrange,
      ),
      body: const Center(
        child: Text(
          "Recipe Suggestion Screen",
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}
