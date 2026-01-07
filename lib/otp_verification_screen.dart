import 'package:flutter/material.dart';
import 'reset_password_screen.dart';

class OtpVerificationScreen extends StatefulWidget {
  final String contact;
  const OtpVerificationScreen({super.key, required this.contact});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final List<TextEditingController> otpControllers =
      List.generate(6, (_) => TextEditingController());

  bool isLoading = false;
  String? error;

  @override
  void dispose() {
    for (var c in otpControllers) {
      c.dispose();
    }
    super.dispose();
  }

  void verifyOtp() async {
    final otp = otpControllers.map((e) => e.text).join();

    if (otp.length != 6) {
      setState(() => error = "Enter 6-digit OTP");
      return;
    }

    setState(() {
      error = null;
      isLoading = true;
    });

    await Future.delayed(const Duration(seconds: 1));

    setState(() => isLoading = false);

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ResetPasswordScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEBE5E1),
      body: Column(
        children: [
          SafeArea(
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => Navigator.pop(context),
                ),
                const Text(
                  "Verify OTP",
                  style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
                ),
                
              ],
            ),
          ),

          Expanded(
            child: Center(
              child: Card(
                color:  Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
                margin: const EdgeInsets.all(20),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        "Enter the 6-digit OTP sent to your contact",
                        
                      ),

                      const SizedBox(height: 20),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: List.generate(6, (i) {
                          return SizedBox(
                            width: 45,
                            child: TextField(
                              controller: otpControllers[i],
                              maxLength: 1,
                              keyboardType: TextInputType.number,
                              textAlign: TextAlign.center,
                              decoration:
                                  const InputDecoration(counterText: ""),
                            ),
                          );
                        }),
                      ),

                      if (error != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 10),
                          child: Text(error!,
                              style: const TextStyle(color: Colors.red)),
                        ),

                      const SizedBox(height: 20),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: isLoading ? null : verifyOtp,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xAB0B7A29),
                            padding: const EdgeInsets.symmetric(vertical: 15),
                          ),
                          child: Text(
                            isLoading ? "Verifying..." : "Verify OTP",
                            style: const TextStyle(fontSize: 20,
                            color: Colors.black87),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
