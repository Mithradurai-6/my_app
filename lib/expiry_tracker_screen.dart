import 'package:flutter/material.dart';

class ExpiryTrackerScreen extends StatelessWidget {
  const ExpiryTrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Expiry Tracker"),
        backgroundColor: Colors.lightGreen,
      ),
      body: const Center(
        child: Text(
          "Expiry Tracker Screen",
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}
