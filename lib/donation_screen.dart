import 'package:flutter/material.dart';

class DonationScreen extends StatefulWidget {
  const DonationScreen({super.key});

  @override
  State<DonationScreen> createState() => _DonationScreenState();
}

class _DonationScreenState extends State<DonationScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final _formKey = GlobalKey<FormState>();

  String foodType = '';
  String quantity = '';
  String pickupLocation = '';
  String description = '';
  DateTime? expiryDate;

  final List<Map<String, String>> donationHistory = [
    {
      'foodType': 'Fresh Vegetables',
      'quantity': '10 kg',
      'status': 'Pending',
      'date': '15 Jan 2024',
    },
    {
      'foodType': 'Cooked Meals',
      'quantity': '20 portions',
      'status': 'Completed',
      'date': '14 Jan 2024',
    },
    {
      'foodType': 'Packaged Food',
      'quantity': '15 items',
      'status': 'In Progress',
      'date': '13 Jan 2024',
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  void submitDonation() {
    if (!_formKey.currentState!.validate()) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Donation posted successfully")),
    );

    _formKey.currentState!.reset();
    setState(() {
      foodType = '';
      expiryDate = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEBE5E1),
      appBar: AppBar(
        title: const Text(
          "Food Donation",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: "Donate"),
            Tab(text: "History"),
            Tab(text: "Tracking"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          buildDonateTab(),
          buildHistoryTab(),
          buildTrackingTab(),
        ],
      ),
    );
  }

  // ---------------- DONATE TAB ----------------

  Widget buildDonateTab() {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    DropdownButtonFormField<String>(
                      initialValue: foodType.isEmpty ? null : foodType,
                      decoration: inputDecoration("Food Type"),
                      items: const [
                        DropdownMenuItem(
                            value: "Fresh",
                            child: Text("Fresh Produce")),
                        DropdownMenuItem(
                            value: "Cooked", child: Text("Cooked Meals")),
                        DropdownMenuItem(
                            value: "Packaged",
                            child: Text("Packaged Food")),
                        DropdownMenuItem(
                            value: "Bakery", child: Text("Bakery Items")),
                      ],
                      onChanged: (v) => setState(() => foodType = v!),
                      validator: (v) => v == null ? "Required" : null,
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      decoration: inputDecoration("Quantity"),
                      validator: (v) => v!.isEmpty ? "Required" : null,
                      onChanged: (v) => quantity = v,
                    ),
                    const SizedBox(height: 14),
                    InkWell(
                      onTap: () async {
                        final picked = await showDatePicker(
                          context: context,
                          firstDate: DateTime.now(),
                          lastDate: DateTime(2035),
                          initialDate: DateTime.now(),
                        );
                        if (picked != null) {
                          setState(() => expiryDate = picked);
                        }
                      },
                      child: InputDecorator(
                        decoration: inputDecoration("Expiry Date"),
                        child: Text(
                          expiryDate == null
                              ? "Select date"
                              : "${expiryDate!.day}/${expiryDate!.month}/${expiryDate!.year}",
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      decoration: inputDecoration("Pickup Location"),
                      validator: (v) => v!.isEmpty ? "Required" : null,
                      onChanged: (v) => pickupLocation = v,
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      maxLines: 3,
                      decoration: inputDecoration("Description"),
                      onChanged: (v) => description = v,
                    ),
                    const SizedBox(height: 22),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14)),
                        ),
                        onPressed: submitDonation,
                        child: const Text(
                          "Post Donation",
                          style:
                              TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ---------------- HISTORY TAB ----------------

  Widget buildHistoryTab() {
    return Center(
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: donationHistory.length,
        itemBuilder: (context, index) {
          final d = donationHistory[index];
          return ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Card(
              margin: const EdgeInsets.only(bottom: 14),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              child: ListTile(
                leading: const Icon(Icons.inventory,
                    color: Colors.green, size: 32),
                title: Text(
                  d['foodType']!,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                    "Qty: ${d['quantity']}\nDate: ${d['date']}"),
                trailing: Text(
                  d['status']!,
                  style: TextStyle(
                    color: d['status'] == 'Completed'
                        ? Colors.green
                        : Colors.orange,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ---------------- TRACKING TAB ----------------

  Widget buildTrackingTab() {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Card(
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: const [
                  TrackingStep(
                    icon: Icons.check_circle,
                    title: "Donation Posted",
                    subtitle: "Your donation has been listed",
                    active: true,
                  ),
                  TrackingStep(
                    icon: Icons.person,
                    title: "Volunteer Assigned",
                    subtitle: "Volunteer will pick up food",
                    active: true,
                  ),
                  TrackingStep(
                    icon: Icons.local_shipping,
                    title: "In Transit",
                    subtitle: "Food is being delivered",
                  ),
                  TrackingStep(
                    icon: Icons.home_filled,
                    title: "Delivered",
                    subtitle: "Food reached recipient",
                    isLast: true,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      border:
          OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide:
            const BorderSide(color: Colors.green, width: 2),
      ),
    );
  }
}

// ---------------- TRACKING STEP ----------------

class TrackingStep extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool active;
  final bool isLast;

  const TrackingStep({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.active = false,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor:
                  active ? Colors.green : Colors.grey.shade300,
              child: Icon(icon, color: Colors.white),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 40,
                color: Colors.grey.shade300,
              ),
          ],
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 4),
                Text(subtitle,
                    style:
                        const TextStyle(color: Colors.black54)),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
