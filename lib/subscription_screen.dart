import 'package:flutter/material.dart';
import 'package:country_picker/country_picker.dart';
import 'visa_payment_screen.dart';
import 'paypal_payment_screen.dart';
import 'creditcard_payment_screen.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  final _formKey = GlobalKey<FormState>();
  String name = '';
  String email = '';
  String phone = '';
  String age = '';
  String gender = '';


  final Color deepGreen = const Color(0xFF1D5F3B);
  final Color lightGreen = const Color(0xFFCFEFCE);
  final Color white = Colors.white;

  void _saveForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Details Saved')),
      );
    }
  }

  void _navigateToPayment(String method) {
    _saveForm(); // Save before navigating
    if (_formKey.currentState!.validate()) {
      Widget nextScreen;
      if (method == 'visa') {
        nextScreen = VisaPaymentScreen(name: name, email: email);
      } else if (method == 'paypal') {
        nextScreen = PayPalPaymentScreen(name: name, email: email);
      } else {
        nextScreen = CreditCardPaymentScreen(name: name, email: email);
      }

      Navigator.push(context, MaterialPageRoute(builder: (_) => nextScreen));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      appBar: AppBar(
        title: const Text('Subscription'),
        backgroundColor: deepGreen,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Icon(Icons.lock_open_rounded, size: 80, color: deepGreen),
            const SizedBox(height: 16),
            Text(
              'Subscribe to Unlock All Features!',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: deepGreen),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            const Text(
              'Fill in your details and choose a payment method to continue.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),

            /// User Form
            Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormField(
                    decoration: InputDecoration(
                      labelText: 'Name',
                      filled: true,
                      fillColor: lightGreen.withOpacity(0.3),
                    ),
                    validator: (value) => value!.isEmpty ? 'Please enter your name' : null,
                    onSaved: (value) => name = value!,
                  ),
                  const SizedBox(height: 12),

                  TextFormField(
                    decoration: InputDecoration(
                      labelText: 'Email',
                      filled: true,
                      fillColor: lightGreen.withOpacity(0.3),
                    ),
                    validator: (value) => value!.isEmpty ? 'Please enter your email' : null,
                    keyboardType: TextInputType.emailAddress,
                    onSaved: (value) => email = value!,
                  ),
                  const SizedBox(height: 12),

                  TextFormField(
                    decoration: InputDecoration(
                      labelText: 'Phone Number',
                      filled: true,
                      fillColor: lightGreen.withOpacity(0.3),
                    ),
                    validator: (value) => value!.isEmpty ? 'Please enter your phone number' : null,
                    keyboardType: TextInputType.phone,
                    onSaved: (value) => phone = value!,
                  ),
                  const SizedBox(height: 12),

                  TextFormField(
                    decoration: InputDecoration(
                      labelText: 'Age',
                      filled: true,
                      fillColor: lightGreen.withOpacity(0.3),
                    ),
                    validator: (value) => value!.isEmpty ? 'Please enter your age' : null,
                    keyboardType: TextInputType.number,
                    onSaved: (value) => age = value!,
                  ),
                  const SizedBox(height: 12),

                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      labelText: 'Gender',
                      filled: true,
                      fillColor: lightGreen.withOpacity(0.3),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'Male', child: Text('Male')),
                      DropdownMenuItem(value: 'Female', child: Text('Female')),
                      DropdownMenuItem(value: 'Other', child: Text('Other')),
                    ],
                    onChanged: (value) => gender = value!,
                    validator: (value) => value == null ? 'Please select your gender' : null,
                    onSaved: (value) => gender = value!,
                  ),
                  const SizedBox(height: 12),




                  ElevatedButton.icon(
                    onPressed: _saveForm,
                    icon: const Icon(Icons.save),
                    label: const Text('Save Details'),
                    style: ElevatedButton.styleFrom(backgroundColor: deepGreen),
                  )
                ],
              ),
            ),
            const SizedBox(height: 30),

            /// Payment Options
            const Text('Choose Payment Method:', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _paymentButton('assets/images/visa2.png', 'Visa', () => _navigateToPayment('visa')),
                _paymentButton('assets/images/paypal2.png', 'PayPal', () => _navigateToPayment('paypal')),
                _paymentButton('assets/images/credit2.jpg', 'Card', () => _navigateToPayment('card')),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _paymentButton(String imagePath, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(width: 60, height: 40, child: Image.asset(imagePath)),
          const SizedBox(height: 4),
          Text(label),
        ],
      ),
    );
  }
}
