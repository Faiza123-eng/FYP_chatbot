import 'package:flutter/material.dart';

class PayPalPaymentScreen extends StatelessWidget {
  final String name;
  final String email;

  const PayPalPaymentScreen({super.key, required this.name, required this.email});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('PayPal Payment'), backgroundColor: const Color(0xFF43A047)),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Text('Paying as $name\nEmail: $email', textAlign: TextAlign.center),
            const SizedBox(height: 20),
            const Text('Redirecting to PayPal login...', style: TextStyle(fontSize: 16)),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF43A047)),
              child: const Text('Continue with PayPal'),
            )
          ],
        ),
      ),
    );
  }
}
