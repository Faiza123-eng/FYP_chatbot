
///Integrated one
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CreditCardPaymentScreen extends StatefulWidget {
  final String name;
  final String email;
  final double amount;

  const CreditCardPaymentScreen({
    super.key,
    required this.name,
    required this.email,
    required this.amount
  });

  @override
  State<CreditCardPaymentScreen> createState() => _CreditCardPaymentScreenState();
}

class _CreditCardPaymentScreenState extends State<CreditCardPaymentScreen> {
  final cardController = CardEditController();
  bool _isLoading = false;
  String? _errorMessage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Credit Card Payment'),
        backgroundColor: const Color(0xFF43A047),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Paying as ${widget.name}\nEmail: ${widget.email}',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 10),
            Text(
              'Amount: \$${widget.amount.toStringAsFixed(2)}',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),

            // Credit Card Form
            CardField(
              controller: cardController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Card details',
              ),
              onCardChanged: (card) {
                setState(() {
                  _errorMessage = null;
                });
              },
            ),

            if (_errorMessage != null)
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Text(
                  _errorMessage!,
                  style: const TextStyle(color: Colors.red),
                ),
              ),

            const SizedBox(height: 32),

            ElevatedButton(
              onPressed: _isLoading ? null : _handlePayment,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF43A047),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: _isLoading
                  ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(color: Colors.white),
              )
                  : const Text(
                'Confirm Payment',
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            )
          ],
        ),
      ),
    );
  }

  Future<void> _handlePayment() async {
    // Check if card details are valid
    if (cardController.complete == false) {
      setState(() {
        _errorMessage = 'Please enter complete card details';
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      // 1. Create payment intent on the server
      final functions = FirebaseFunctions.instance;
      final result = await functions
          .httpsCallable('createPaymentIntent')
          .call({
        'amount': widget.amount,
        'currency': 'usd',
      });

      final clientSecret = result.data['clientSecret'];

      // 2. Confirm the payment with the card details
      final paymentIntent = await Stripe.instance.confirmPayment(
        paymentIntentClientSecret: clientSecret,
        data: PaymentMethodParams.card(
          paymentMethodData: PaymentMethodData(
            billingDetails: BillingDetails(
              name: widget.name,
              email: widget.email,
            ),
          ),
        ),
      );

      if (paymentIntent.status == PaymentIntentsStatus.Succeeded) {
        // 3. Record the subscription in Firestore
        final userId = FirebaseAuth.instance.currentUser?.uid ?? widget.email;

        await functions.httpsCallable('recordSubscription').call({
          'userId': userId,
          'email': widget.email,
          'plan': 'monthly',
          'amount': widget.amount,
          'paymentMethod': 'credit',
        });

        if (!mounted) return;

        // Show success message and navigate back
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Payment successful!')),
        );

        // Navigate back to previous screen
        Navigator.pop(context);
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Payment failed: ${e.toString()}';
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }
}
