import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'volunteer_registration_screen.dart';
import 'organization_registration_screen.dart';
import 'role_screen.dart'; // ✅ ADD THIS IMPORT

class RegistrationType extends StatefulWidget {
  const RegistrationType({super.key});

  @override
  RegistrationTypeState createState() => RegistrationTypeState();
}

class RegistrationTypeState extends State<RegistrationType> {
  String selectedType = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEBE5E1),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            // ✅ ONLY CHANGE HERE
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => const RoleScreen(),
              ),
            );
          },
        ),
        title: const Text(
          "Choose Registration Type",
          style: TextStyle(
            color: Colors.black,
            fontSize: 27,
            fontWeight: FontWeight.bold,
          ),
        ),
        titleSpacing: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            const SizedBox(height: 12),
            const Text(
              "Select how you’d like to register as a food donor",
              style: TextStyle(fontSize: 20),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),

            Center(
              child: TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const LoginScreen(),
                    ),
                  );
                },
                child: RichText(
                  text: const TextSpan(
                    children: [
                      TextSpan(
                        text: "Already have an account? ",
                        style:
                            TextStyle(color: Colors.black87, fontSize: 16),
                      ),
                      TextSpan(
                        text: "Login here",
                        style: TextStyle(
                          color: Colors.green,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            InkWell(
              onTap: () {
                setState(() => selectedType = 'individual');
              },
              child: buildCard(
                isSelected: selectedType == 'individual',
                image: "assets/images/individual_login.png",
                title: "Individual Volunteer",
                desc:
                    "Register as an individual volunteer to help with food distribution",
              ),
            ),

            InkWell(
              onTap: () {
                setState(() => selectedType = 'organization');
              },
              child: buildCard(
                isSelected: selectedType == 'organization',
                image: "assets/images/organization.png",
                title: "Organization",
                desc:
                    "Register your NGO, Trust, Orphanage, Restaurant, or Hotel",
              ),
            ),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xAB0B7A29),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  if (selectedType == 'individual') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const VolunteerRegistrationScreen(),
                      ),
                    );
                  } else if (selectedType == 'organization') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const OrganizationRegistrationScreen(),
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content:
                            Text("Please select a registration type"),
                      ),
                    );
                  }
                },
                child: const Text(
                  "Continue",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget buildCard({
    required bool isSelected,
    required String image,
    required String title,
    required String desc,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 25),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: isSelected
            ? Border.all(color: Colors.green, width: 2)
            : null,
      ),
      child: Column(
        children: [
          SizedBox(
            width: 72,
            height: 62,
            child: Image.asset(image, fit: BoxFit.contain),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            desc,
            style: const TextStyle(fontSize: 18),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
