import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        backgroundColor: Colors.grey,
      ),
      body: const Center(
        child: Text(
          "Settings Screen",
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}
