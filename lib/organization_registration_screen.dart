import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

class OrganizationRegistrationScreen extends StatefulWidget {
  const OrganizationRegistrationScreen({super.key});

  @override
  State<OrganizationRegistrationScreen> createState() =>
      _OrganizationRegistrationScreenState();
}

class _OrganizationRegistrationScreenState
    extends State<OrganizationRegistrationScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final orgNameCtrl = TextEditingController();
  final regNoCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final mobileCtrl = TextEditingController();
  final otpCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  final confirmPasswordCtrl = TextEditingController();

  final streetCtrl = TextEditingController();
  final cityCtrl = TextEditingController();
  final areaCtrl = TextEditingController();

  final contactNameCtrl = TextEditingController();
  final alternatePhoneCtrl = TextEditingController();

  bool otpSent = false;
  bool infoVerified = false;
  bool termsAccepted = false;

  String preference = "Cooked Food";

  List<PlatformFile> documents = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  Future<void> pickFiles() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
    );
    if (result != null) {
      setState(() => documents.addAll(result.files));
    }
  }

  InputDecoration inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.green, width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEBE5E1),
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          "Organization Registration",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFFEBE5E1),
      ),
      body: Column(
        children: [
          const SizedBox(height: 12),

          Container(
            margin: const EdgeInsets.symmetric(horizontal: 12),
            padding: const EdgeInsets.all(6),
            child: TabBar(
              controller: _tabController,
              indicator: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              labelColor: Colors.black,
              unselectedLabelColor: Colors.black,
              indicatorColor: Colors.transparent,
              tabs: const [
                SizedBox(
                  width: 200,
                  height: 30,
                  child: Center(child: Text("Organization", style: TextStyle(fontSize: 13))),
                ),
                SizedBox(
                  width: 120,
                  height: 30,
                  child: Center(child: Text("Documents", style: TextStyle(fontSize: 13))),
                ),
                SizedBox(
                  width: 200,
                  height: 40,
                  child: Center(child: Text("Contact & Agreement", style: TextStyle(fontSize: 13))),
                ),
              ],
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    organizationTab(),
                    documentTab(),
                    contactAgreementTab(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------- ORGANIZATION TAB ----------------

  Widget organizationTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextFormField(controller: orgNameCtrl, decoration: inputDecoration("Organization Name *")),
          const SizedBox(height: 12),
          TextFormField(controller: regNoCtrl, decoration: inputDecoration("Registration Number *")),
          const SizedBox(height: 12),
          TextFormField(controller: emailCtrl, decoration: inputDecoration("Email *")),
          const SizedBox(height: 12),

          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: mobileCtrl,
                  decoration: inputDecoration("Mobile Number *"),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                onPressed: () => setState(() => otpSent = true),
                child: Text(
                  otpSent ? "Resend OTP" : "Send OTP",
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),

          if (otpSent) ...[
            const SizedBox(height: 12),
            TextFormField(controller: otpCtrl, decoration: inputDecoration("OTP *")),
          ],

          const SizedBox(height: 12),
          TextFormField(controller: passwordCtrl, decoration: inputDecoration("Password *")),
          const SizedBox(height: 12),
          TextFormField(controller: confirmPasswordCtrl, decoration: inputDecoration("Confirm Password *")),
          const SizedBox(height: 12),

          TextFormField(controller: streetCtrl, decoration: inputDecoration("Street Address *")),
          const SizedBox(height: 12),
          TextFormField(controller: cityCtrl, decoration: inputDecoration("City *")),
          const SizedBox(height: 12),
          TextFormField(controller: areaCtrl, decoration: inputDecoration("Operational / Service Area *")),
        ],
      ),
    );
  }

  // ---------------- DOCUMENT TAB ----------------

  Widget uploadBox() {
    return GestureDetector(
      onTap: pickFiles,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFFEBE5E1), // ✅ ONLY CHANGE
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: const [
            Icon(Icons.upload_file, size: 60),
            SizedBox(height: 10,width: 370),
            Text("Click to upload or drag and drop"),
            Text(".PDF, .JPG, .JPEG, .PNG (MAX 5MB)", style: TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget documentTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Document Verification", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          const Text("Upload required verification documents"),
          const SizedBox(height: 20),

          const Text("Registration Certificate / Trust Deed *"),
          uploadBox(),
          const Text("FSSAI / Business License *"),
          uploadBox(),
          const Text("GST / Tax ID (Optional)"),
          uploadBox(),
          const Text("ID Proof of Authorized Signatory (Optional)"),
          uploadBox(),
        ],
      ),
    );
  }

  // ---------------- CONTACT & AGREEMENT TAB ----------------

  Widget contactAgreementTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextFormField(controller: contactNameCtrl, decoration: inputDecoration("Contact Person Name *")),
          const SizedBox(height: 12),
          TextFormField(decoration: inputDecoration("Designation / Role *")),
          const SizedBox(height: 12),
          TextFormField(controller: alternatePhoneCtrl, decoration: inputDecoration("Alternate Phone *")),
          const SizedBox(height: 12),

          const Align(
            alignment: Alignment.centerLeft,
            child: Text("Preferences", style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
          ),

          RadioListTile(
            value: "Cooked Food",
            groupValue: preference,
            onChanged: (v) => setState(() => preference = v.toString()),
            title: const Text("Cooked Food"),
          ),
          RadioListTile(
            value: "Packaged Food",
            groupValue: preference,
            onChanged: (v) => setState(() => preference = v.toString()),
            title: const Text("Packaged Food"),
          ),
          RadioListTile(
            value: "Groceries",
            groupValue: preference,
            onChanged: (v) => setState(() => preference = v.toString()),
            title: const Text("Groceries"),
          ),

          const Divider(),

          CheckboxListTile(
            controlAffinity: ListTileControlAffinity.leading,
            value: infoVerified,
            onChanged: (v) => setState(() => infoVerified = v!),
            title: const Text("I confirm all information is true to my knowledge."),
          ),
          CheckboxListTile(
            controlAffinity: ListTileControlAffinity.leading,
            value: termsAccepted,
            onChanged: (v) => setState(() => termsAccepted = v!),
            title: const Text("I accept the Terms & Conditions and Privacy Policy."),
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: 250,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              onPressed: () {},
              child: const Text(
                "Register Organization",
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
