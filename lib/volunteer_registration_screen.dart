import 'package:flutter/material.dart';

class VolunteerRegistrationScreen extends StatefulWidget {
  const VolunteerRegistrationScreen({super.key});

  @override
  State<VolunteerRegistrationScreen> createState() =>
      _VolunteerRegistrationScreenState();
}

class _VolunteerRegistrationScreenState
    extends State<VolunteerRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

  final fullNameCtrl = TextEditingController();
  final mobileCtrl = TextEditingController();
  final otpCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  final confirmPasswordCtrl = TextEditingController();
  final cityCtrl = TextEditingController();
  final pincodeCtrl = TextEditingController();
  final govIdNumberCtrl = TextEditingController();

  bool otpSent = false;
  bool isLoading = false;
  bool termsAccepted = false;

  String preferredRole = '';
  String availability = '';
  String govIdType = '';

  // ---------- COMMON INPUT DECORATION ----------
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

  void sendOtp() {
    if (mobileCtrl.text.isEmpty) {
      showSnack('Please enter mobile number');
      return;
    }
    setState(() => otpSent = true);
    showSnack('OTP sent to your mobile number');
  }

  void register() {
    if (!_formKey.currentState!.validate()) return;

    if (passwordCtrl.text != confirmPasswordCtrl.text) {
      showSnack('Passwords do not match');
      return;
    }

    if (!termsAccepted) {
      showSnack('Please accept terms & conditions');
      return;
    }

    if (!otpSent || otpCtrl.text.isEmpty) {
      showSnack('Please verify OTP');
      return;
    }

    setState(() => isLoading = true);

    Future.delayed(const Duration(seconds: 2), () {
      setState(() => isLoading = false);
      showSnack('Registration successful');
      Navigator.pop(context);
    });
  }

  void showSnack(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEBE5E1),
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: const Color(0xFFEBE5E1),
        elevation: 0,
        title: const Text(
          "Volunteer Registration",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  buildTextField(fullNameCtrl, 'Full Name'),
                  buildMobileField(),
                  if (otpSent) buildTextField(otpCtrl, 'OTP'),

                  buildTextField(
                    emailCtrl,
                    'Email (Optional)',
                    required: false,
                  ),
                  buildTextField(passwordCtrl, 'Password',
                      isPassword: true),
                  buildTextField(confirmPasswordCtrl, 'Confirm Password',
                      isPassword: true),

                  buildTextField(cityCtrl, 'City'),
                  buildTextField(pincodeCtrl, 'Pincode'),

                  buildDropdown(
                    label: 'Preferred Role',
                    value: preferredRole,
                    items: ['Pickup', 'Delivery', 'Both'],
                    onChanged: (v) => setState(() => preferredRole = v!),
                  ),

                  buildDropdown(
                    label: 'Availability',
                    value: availability,
                    items: ['Weekdays', 'Weekends', 'Both'],
                    onChanged: (v) => setState(() => availability = v!),
                  ),

                  buildDropdown(
                    label: 'Government ID Type (Optional)',
                    value: govIdType,
                    items: [
                      'Aadhar Card',
                      'PAN Card',
                      'Driving License',
                      'Voter ID'
                    ],
                    required: false,
                    onChanged: (v) => setState(() => govIdType = v!),
                  ),

                  buildTextField(
                    govIdNumberCtrl,
                    'Government ID Number (Optional)',
                    required: false,
                  ),

                  /// ✅ FIXED CHECKBOX ALIGNMENT (ONLY CHANGE)
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                    value: termsAccepted,
                    onChanged: (v) =>
                        setState(() => termsAccepted = v!),
                    title: const Text(
                      'I accept Terms & Conditions and Privacy Policy',
                      style: TextStyle(fontSize: 14),
                    ),
                  ),

                  const SizedBox(height: 16),

                  SizedBox(
                    width: 250,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        padding:
                            const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: isLoading ? null : register,
                      child: Text(
                        isLoading ? 'Registering...' : 'Register',
                        style: const TextStyle(
                            fontSize: 18, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ---------- FIELD BUILDERS ----------

  Widget buildTextField(
    TextEditingController controller,
    String label, {
    bool isPassword = false,
    bool required = true,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        obscureText: isPassword,
        decoration: inputDecoration(label),
        validator: required
            ? (v) => v == null || v.isEmpty ? 'Required' : null
            : null,
      ),
    );
  }

  Widget buildMobileField() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Expanded(
            child: TextFormField(
              controller: mobileCtrl,
              decoration: inputDecoration('Mobile Number'),
              validator: (v) =>
                  v == null || v.isEmpty ? 'Required' : null,
            ),
          ),
          const SizedBox(width: 8),
          ElevatedButton(
            style:
                ElevatedButton.styleFrom(backgroundColor: Colors.green),
            onPressed: sendOtp,
            child: Text(
              otpSent ? 'Resend OTP' : 'Send OTP',
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildDropdown({
    required String label,
    required String value,
    required List<String> items,
    required Function(String?) onChanged,
    bool required = true,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DropdownButtonFormField<String>(
        initialValue: value.isEmpty ? null : value,
        decoration: inputDecoration(label),
        items: items
            .map((e) =>
                DropdownMenuItem(value: e, child: Text(e)))
            .toList(),
        onChanged: onChanged,
        validator: required
            ? (v) => v == null ? 'Required' : null
            : null,
      ),
    );
  }
}
