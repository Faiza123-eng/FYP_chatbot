import 'package:flutter/material.dart';

class CreditCardPaymentScreen extends StatelessWidget {
  final String name;
  final String email;

  const CreditCardPaymentScreen({super.key, required this.name, required this.email});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Credit Card Payment'), backgroundColor: const Color(0xFF43A047)),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Text('Paying as $name\nEmail: $email', textAlign: TextAlign.center),
            const SizedBox(height: 20),
            const TextField(decoration: InputDecoration(labelText: 'Cardholder Name')),
            const SizedBox(height: 12),
            const TextField(decoration: InputDecoration(labelText: 'Card Number')),
            const SizedBox(height: 12),
            const TextField(decoration: InputDecoration(labelText: 'Expiration Date')),
            const SizedBox(height: 12),
            const TextField(decoration: InputDecoration(labelText: 'CVV')),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF43A047)),
              child: const Text('Confirm Payment'),
            )
          ],
        ),
      ),
    );
  }
}
