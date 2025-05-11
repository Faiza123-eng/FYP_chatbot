// //Integrated one
// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'visa_payment_screen.dart';
// import 'paypal_payment_screen.dart';
// import 'creditcard_payment_screen.dart';
//
// class SubscriptionScreen extends StatefulWidget {
//   const SubscriptionScreen({super.key});
//
//   @override
//   State<SubscriptionScreen> createState() => _SubscriptionScreenState();
// }
//
// class _SubscriptionScreenState extends State<SubscriptionScreen> {
//   final _formKey = GlobalKey<FormState>();
//   String name = '';
//   String email = '';
//   String phone = '';
//   String age = '';
//   String gender = '';
//   bool _isLoading = false;
//
//   final Color deepGreen = const Color(0xFF1D5F3B);
//   final Color lightGreen = const Color(0xFFCFEFCE);
//   final Color white = Colors.white;
//
//   Future<void> _saveForm() async {
//     if (_formKey.currentState!.validate()) {
//       setState(() {
//         _isLoading = true;
//       });
//
//       try {
//         _formKey.currentState!.save();
//
//         // Get current user if logged in
//         final user = FirebaseAuth.instance.currentUser;
//         final userId = user?.uid ?? email; // Use email as ID if not logged in
//
//         // Save user data to Firestore
//         await FirebaseFirestore.instance.collection('users').doc(userId).set({
//           'name': name,
//           'email': email,
//           'phone': phone,
//           'age': age,
//           'gender': gender,
//           'updatedAt': FieldValue.serverTimestamp(),
//         }, SetOptions(merge: true));
//
//         if (mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text('Details Saved')),
//           );
//         }
//       } catch (e) {
//         if (mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text('Error saving data: $e')),
//           );
//         }
//       } finally {
//         if (mounted) {
//           setState(() {
//             _isLoading = false;
//           });
//         }
//       }
//     }
//   }
//
//   void _navigateToPayment(String method) async {
//     await _saveForm(); // Save before navigating
//
//     if (_formKey.currentState!.validate() && mounted) {
//       Widget nextScreen;
//
//       // Pass subscription price to all payment screens
//       final double subscriptionPrice = 9.99; // Monthly subscription price
//
//       if (method == 'visa') {
//         nextScreen = VisaPaymentScreen(
//           name: name,
//           email: email,
//           amount: subscriptionPrice,
//         );
//       } else if (method == 'paypal') {
//         nextScreen = PayPalPaymentScreen(
//           name: name,
//           email: email,
//           amount: subscriptionPrice,
//         );
//       } else {
//         nextScreen = CreditCardPaymentScreen(
//           name: name,
//           email: email,
//           amount: subscriptionPrice,
//         );
//       }
//
//       Navigator.push(context, MaterialPageRoute(builder: (_) => nextScreen));
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: white,
//       appBar: AppBar(
//         title: const Text('Subscription'),
//         backgroundColor: deepGreen,
//         foregroundColor: Colors.white,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(24.0),
//         child: Column(
//           children: [
//             Icon(Icons.lock_open_rounded, size: 80, color: deepGreen),
//             const SizedBox(height: 16),
//             Text(
//               'Subscribe to Unlock All Features!',
//               style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: deepGreen),
//               textAlign: TextAlign.center,
//             ),
//             const SizedBox(height: 8),
//             const Text(
//               'Fill in your details and choose a payment method to continue.',
//               textAlign: TextAlign.center,
//             ),
//             const SizedBox(height: 24),
//
//             // User Form
//             Form(
//               key: _formKey,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   TextFormField(
//                     decoration: InputDecoration(
//                       labelText: 'Name',
//                       filled: true,
//                       fillColor: lightGreen.withOpacity(0.3),
//                     ),
//                     validator: (value) => value!.isEmpty ? 'Please enter your name' : null,
//                     onSaved: (value) => name = value!,
//                   ),
//                   const SizedBox(height: 12),
//
//                   TextFormField(
//                     decoration: InputDecoration(
//                       labelText: 'Email',
//                       filled: true,
//                       fillColor: lightGreen.withOpacity(0.3),
//                     ),
//                     validator: (value) {
//                       if (value!.isEmpty) return 'Please enter your email';
//                       if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
//                         return 'Please enter a valid email';
//                       }
//                       return null;
//                     },
//                     keyboardType: TextInputType.emailAddress,
//                     onSaved: (value) => email = value!,
//                   ),
//                   const SizedBox(height: 12),
//
//                   TextFormField(
//                     decoration: InputDecoration(
//                       labelText: 'Phone Number',
//                       filled: true,
//                       fillColor: lightGreen.withOpacity(0.3),
//                     ),
//                     validator: (value) => value!.isEmpty ? 'Please enter your phone number' : null,
//                     keyboardType: TextInputType.phone,
//                     onSaved: (value) => phone = value!,
//                   ),
//                   const SizedBox(height: 12),
//
//                   TextFormField(
//                     decoration: InputDecoration(
//                       labelText: 'Age',
//                       filled: true,
//                       fillColor: lightGreen.withOpacity(0.3),
//                     ),
//                     validator: (value) => value!.isEmpty ? 'Please enter your age' : null,
//                     keyboardType: TextInputType.number,
//                     onSaved: (value) => age = value!,
//                   ),
//                   const SizedBox(height: 12),
//
//                   DropdownButtonFormField<String>(
//                     decoration: InputDecoration(
//                       labelText: 'Gender',
//                       filled: true,
//                       fillColor: lightGreen.withOpacity(0.3),
//                     ),
//                     items: const [
//                       DropdownMenuItem(value: 'Male', child: Text('Male')),
//                       DropdownMenuItem(value: 'Female', child: Text('Female')),
//                       DropdownMenuItem(value: 'Other', child: Text('Other')),
//                     ],
//                     onChanged: (value) => gender = value!,
//                     validator: (value) => value == null ? 'Please select your gender' : null,
//                     onSaved: (value) => gender = value!,
//                   ),
//                   const SizedBox(height: 12),
//
//                   ElevatedButton.icon(
//                     onPressed: _isLoading ? null : _saveForm,
//                     icon: _isLoading
//                         ? SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: deepGreen))
//                         : const Icon(Icons.save),
//                     label: const Text('Save Details'),
//                     style: ElevatedButton.styleFrom(backgroundColor: Colors.white12),
//                   )
//                 ],
//               ),
//             ),
//             const SizedBox(height: 30),
//
//             // Payment Options
//             const Text('Choose Payment Method:', style: TextStyle(fontWeight: FontWeight.bold)),
//             const SizedBox(height: 12),
//
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 _paymentButton('assets/images/visacard.png', 'Visa', () => _navigateToPayment('visa')),
//                 _paymentButton('assets/images/paypal2.png', 'PayPal', () => _navigateToPayment('paypal')),
//                 _paymentButton('assets/images/credit-card.png', 'Card', () => _navigateToPayment('card')),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _paymentButton(String imagePath, String label, VoidCallback onTap) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Column(
//         children: [
//           Container(width: 60, height: 40, child: Image.asset(imagePath)),
//           const SizedBox(height: 4),
//           Text(label),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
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
  bool _isLoading = false;

  final Color deepGreen = const Color(0xFF1D5F3B);
  final Color lightGreen = const Color(0xFFCFEFCE);
  final Color white = Colors.white;

  Future<bool> _saveForm() async {
    if (!_formKey.currentState!.validate()) {
      return false;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      _formKey.currentState!.save();

      // Get current user if logged in
      final user = FirebaseAuth.instance.currentUser;
      final userId = user?.uid ?? email; // Use email as ID if not logged in

      // Save user data to Firestore
      await FirebaseFirestore.instance.collection('users').doc(userId).set({
        'name': name,
        'email': email,
        'phone': phone,
        'age': age,
        'gender': gender,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Details Saved')),
        );
      }
      return true;
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error saving data: $e')),
        );
      }
      return false;
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _handleSaveOnly() async {
    await _saveForm();
  }

  Future<void> _navigateToPayment(String method) async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    // Save form data first
    _formKey.currentState!.save();

    // Save to Firestore
    bool saveSuccess = await _saveForm();

    if (saveSuccess && mounted) {
      // Fixed subscription price
      final double subscriptionPrice = 9.99;

      // Create the appropriate payment screen
      Widget nextScreen;

      if (method == 'visa') {
        nextScreen = VisaPaymentScreen(
          name: name,
          email: email,
          amount: subscriptionPrice,
        );
      } else if (method == 'paypal') {
        nextScreen = PayPalPaymentScreen(
          name: name,
          email: email,
          amount: subscriptionPrice,
        );
      } else {
        nextScreen = CreditCardPaymentScreen(
          name: name,
          email: email,
          amount: subscriptionPrice,
        );
      }

      // Actually navigate to the payment screen
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => nextScreen),
      );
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

            // User Form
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
                    validator: (value) {
                      if (value!.isEmpty) return 'Please enter your email';
                      if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value)) {
                        return 'Please enter a valid email';
                      }
                      return null;
                    },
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
                    onPressed: _isLoading ? null : _handleSaveOnly,
                    icon: _isLoading
                        ? SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: deepGreen))
                        : const Icon(Icons.save),
                    label: const Text('Save Details'),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.white12),
                  )
                ],
              ),
            ),
            const SizedBox(height: 30),

            // Payment Options
            const Text('Choose Payment Method:', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _paymentButton('assets/images/visacard.png', 'Visa', () => _navigateToPayment('visa')),
                _paymentButton('assets/images/paypal2.png', 'PayPal', () => _navigateToPayment('paypal')),
                _paymentButton('assets/images/credit-card.png', 'Card', () => _navigateToPayment('card')),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _paymentButton(String imagePath, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: _isLoading ? null : onTap,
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