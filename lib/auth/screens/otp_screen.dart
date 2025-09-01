import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';

import '../services/auth_service.dart';

class OTPScreen extends StatelessWidget {
  final String verificationId;
  const OTPScreen({super.key, required this.verificationId});

  @override
  Widget build(BuildContext context) {
    final AuthService authService = AuthService();

    return Scaffold(
      appBar: AppBar(
        title: const Text('OTP Verification'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Enter the OTP sent to your phone'),
            const SizedBox(height: 20),
            Pinput(
              length: 6,
              onCompleted: (pin) {
                authService.verifyOTP(context, verificationId, pin);
              },
            ),
          ],
        ),
      ),
    );
  }
}
