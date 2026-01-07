import 'package:flutter/material.dart';
import 'role_screen.dart'; // next screen after splash

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: const Color.fromARGB(255, 76, 135, 78),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Logo
            Flexible(
              flex: 4,
              child: Image.network(
                "https://storage.googleapis.com/tagjs-prod.appspot.com/v1/h1na1jKjV1/3goxyiel_expires_30_days.png",
                fit: BoxFit.contain,
                width: size.width * 0.5,
              ),
            ),

            const SizedBox(height: 20),

            // App Name
            const Text(
              "Smart Pantry",
              style: TextStyle(
                color: Colors.white,
                fontSize: 42,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            // Subtitle
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: const Text(
                "Connecting communities through food sharing and sustainability",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 40),

            // ✅ Get Started Button
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 40),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              onPressed: () {
                // Navigate to RoleScreen when button is tapped
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const RoleScreen()),
                );
              },
              child: const Text(
                "Get Started",
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
