import 'package:flutter/material.dart';
import 'donation_screen.dart';
import 'expiry_tracker_screen.dart';
import 'receipe_suggestion_screen.dart';
import 'profile_screen.dart';
import 'settings_screen.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex = 0;

  void handleBottomNav(int index) {
    setState(() => currentIndex = index);

    if (index == 1) {
      Navigator.push(context,
          MaterialPageRoute(builder: (_) => const DonationScreen()));
    } else if (index == 2) {
      Navigator.push(context,
          MaterialPageRoute(builder: (_) => const ExpiryTrackerScreen()));
    } else if (index == 3) {
      Navigator.push(context,
          MaterialPageRoute(builder: (_) => const ExpiryTrackerScreen()));
    } else if (index == 4) {
      Navigator.push(context,
          MaterialPageRoute(builder: (_) => const RecipeSuggestionScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEDE7E3),

      // ---------------- APP BAR ----------------
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Smart Pantry",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        titleSpacing: 0,
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.menu, color: Colors.black),
            onSelected: (value) {
              if (value == 'profile') {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const ProfileScreen()));
              } else if (value == 'settings') {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const SettingsScreen()));
              }
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'profile', child: Text("Profile")),
              PopupMenuItem(value: 'settings', child: Text("Settings")),
            ],
          ),
        ],
      ),

      // ---------------- BODY ----------------
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              const Text(
                "Welcome back!",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              const Text(
                "What would you like to do today?",
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
              const SizedBox(height: 20),

              // Donate Food
              GestureDetector(
                onTap: () {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const DonationScreen()));
                },
                child: featureCard(
                  icon: Icons.volunteer_activism,
                  title: "Donate Food",
                  subtitle: "Share surplus food with those in need",
                  iconColor: Colors.green,
                ),
              ),

              // Expiry Tracker
              GestureDetector(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const ExpiryTrackerScreen()));
                },
                child: featureCard(
                  icon: Icons.event_available,
                  title: "Expiry Tracker",
                  subtitle: "Track and manage food expiration dates",
                  iconColor: Colors.lightGreen,
                ),
              ),

              // Near Expiry Sale
              GestureDetector(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const ExpiryTrackerScreen()));
                },
                child: featureCard(
                  icon: Icons.sell,
                  title: "Near-Expiry Sale",
                  subtitle: "Buy or sell food nearing expiration",
                  iconColor: Colors.orange,
                ),
              ),

              // Recipe Suggestion
              GestureDetector(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) =>
                              const RecipeSuggestionScreen()));
                },
                child: featureCard(
                  icon: Icons.restaurant_menu,
                  title: "Recipe Suggestion",
                  subtitle: "Get recipe suggestions based on your items",
                  iconColor: Colors.deepOrange,
                ),
              ),
            ],
          ),
        ),
      ),

      // ---------------- BOTTOM NAV ----------------
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: handleBottomNav,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black54,
        selectedFontSize: 12,
        unselectedFontSize: 11,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: "Donate",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.access_time),
            label: "Expiry Tracker",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.sell),
            label: "Sale",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant),
            label: "Recipes",
          ),
        ],
      ),
    );
  }

  // ---------------- CARD WIDGET ----------------
  Widget featureCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color iconColor,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: iconColor.withOpacity(0.15),
            child: Icon(icon, color: iconColor, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(subtitle,
                    style: const TextStyle(
                        fontSize: 14, color: Colors.black54)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
