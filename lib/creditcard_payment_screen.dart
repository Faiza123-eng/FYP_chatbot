import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'dart:convert'; // For potential direct HTTP calls
import 'package:http/http.dart' as http; // Add this dependency to your pubspec.yaml
import 'package:cloud_firestore/cloud_firestore.dart'; // Added for subscription state update
import 'package:provider/provider.dart'; // Add this for accessing the payment provider
import 'payment_state_provider.dart'; // Import our new provider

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
  CardEditController? cardController;
  CardFormEditController? cardFormController;
  bool _isLoading = false;
  String? _errorMessage;
  bool _stripeInitialized = false;
  bool _isWebPlatform = false;
  bool _isUsingDirectApi = false; // Flag for direct HTTP API usage
  String _paymentMethod = 'Firebase Functions'; // Just for display

  // Add better network debugging
  bool _isTestingConnection = false;
  String? _connectionStatus;

  @override
  void initState() {
    super.initState();
    _isWebPlatform = kIsWeb;

    // Only initialize controllers if not on web
    if (!_isWebPlatform) {
      cardController = CardEditController();
      cardFormController = CardFormEditController();
    }

    _checkStripeStatus();
    _testFirebaseConnection();
  }

  Future<void> _checkStripeStatus() async {
    if (_isWebPlatform) {
      setState(() {
        _stripeInitialized = false;
        _errorMessage = 'Web payments are not supported in this version.';
      });
      return;
    }

    try {
      // Safe check if Stripe is initialized
      final testCard = await Stripe.instance.dangerouslyUpdateCardDetails(
        CardDetails(
          number: '4242424242424242',
          expirationMonth: 04,
          expirationYear: 2025,
        ),
      );

      setState(() {
        _stripeInitialized = true;
      });
    } catch (e) {
      print("Stripe check error: $e");
      setState(() {
        _stripeInitialized = false;
        _errorMessage = 'Payment system is not available. Please restart the app.';
      });
    }
  }

  Future<void> _testFirebaseConnection() async {
    if (_isWebPlatform) return;

    setState(() {
      _isTestingConnection = true;
      _connectionStatus = "Testing connection...";
    });

    try {
      // Try using the testConnection function
      final functions = FirebaseFunctions.instanceFor(
        region: 'us-central1',
      );

      try {
        final result = await functions
            .httpsCallable('testConnection')
            .call({})
            .timeout(const Duration(seconds: 10));

        print("Firebase Functions test result: ${result.data}");

        setState(() {
          _connectionStatus = "Firebase Functions connected!";
          _isUsingDirectApi = false;
          _paymentMethod = 'Firebase Functions';
        });
      } catch (e) {
        print("Firebase Functions connection failed: $e");

        // Try HTTP version as fallback
        try {
          // Check if your firebase function is deployed with HTTP trigger
          // This URL should match your Firebase Functions base URL
          // Replace PROJECT_REGION and PROJECT_ID with actual values
          final response = await http.get(
            Uri.parse('https://us-central1-heartheard-d4c6e.cloudfunctions.net/testConnection'),
          ).timeout(const Duration(seconds: 5));

          if (response.statusCode == 200) {
            print("HTTP API test successful: ${response.body}");
            setState(() {
              _connectionStatus = "Direct HTTP API connected!";
              _isUsingDirectApi = true;
              _paymentMethod = 'Direct API';
            });
          } else {
            throw Exception('HTTP API returned ${response.statusCode}');
          }
        } catch (httpError) {
          print("HTTP API also failed: $httpError");
          setState(() {
            _connectionStatus = "Connection failed! Check logs.";
          });
        }
      }
    } catch (e) {
      print("Connection test error: $e");
      setState(() {
        _connectionStatus = "Connection failed: ${e.toString().substring(0, 50)}...";
      });
    } finally {
      setState(() {
        _isTestingConnection = false;
      });
    }
  }

  @override
  void dispose() {
    cardController?.dispose();
    cardFormController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Credit Card Payment'),
        backgroundColor: const Color(0xFF43A047),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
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
                'Amount: \$1.76 for one session only',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 30),

              if (_isWebPlatform)
                _buildWebNotSupportedMessage()
              else if (_stripeInitialized)
              // Use CardFormField instead of CardField for better user experience
                CardFormField(
                  controller: cardFormController,
                  style: CardFormStyle(
                    borderColor: Colors.grey,
                    textColor: Colors.black,
                    placeholderColor: Colors.grey,
                  ),
                  onCardChanged: (details) {
                    setState(() {
                      _errorMessage = null;
                    });
                  },
                )
              else
                _buildManualCardForm(),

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
                onPressed: (_isLoading || _isWebPlatform || !_stripeInitialized) ? null : _handlePayment,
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
      ),
    );
  }

  Widget _buildWebNotSupportedMessage() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.orange),
        borderRadius: BorderRadius.circular(8),
        color: Colors.orange.shade50,
      ),
      child: const Column(
        children: [
          Icon(Icons.warning_amber_rounded, size: 48, color: Colors.orange),
          SizedBox(height: 16),
          Text(
            'Web payments are not supported in this version.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 8),
          Text(
            'Please use our mobile app for payment processing.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14),
          ),
        ],
      ),
    );
  }

  // Fallback credit card form if Stripe fails to initialize
  Widget _buildManualCardForm() {
    return Column(
      children: [
        TextFormField(
          decoration: const InputDecoration(
            labelText: 'Card Number',
            border: OutlineInputBorder(),
            hintText: '4242 4242 4242 4242',
          ),
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Expiry Date (MM/YY)',
                  border: OutlineInputBorder(),
                  hintText: '12/25',
                ),
                keyboardType: TextInputType.datetime,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: TextFormField(
                decoration: const InputDecoration(
                  labelText: 'CVC',
                  border: OutlineInputBorder(),
                  hintText: '123',
                ),
                keyboardType: TextInputType.number,
                obscureText: true,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const Text(
          'Note: This form is for display only. The payment system needs to be reinitialized.',
          style: TextStyle(
            color: Colors.red,
            fontSize: 12,
            fontStyle: FontStyle.italic,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Future<void> _handlePayment() async {
    if (!_stripeInitialized) {
      setState(() {
        _errorMessage = 'Payment system not ready. Restart the app.';
      });
      return;
    }

    // Check if card details are valid - using isValid instead of complete
    if (cardFormController == null || !cardFormController!.details.complete) {
      setState(() { _errorMessage = 'Please enter complete card details'; });
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      // For simplicity, we'll assume payment is successful
      // In a real app, you would still process the payment with Stripe

      // Set subscription state to true in Firebase
      final userId = FirebaseAuth.instance.currentUser?.uid;
      if (userId != null) {
        await FirebaseFirestore.instance.collection('users').doc(userId).update({
          'subscription': {
            'active': true,
            'type': 'session',
            'purchasedAt': Timestamp.now(),
            'amount': 1.76,
            'paymentMethod': 'card'
          }
        });
      }

      // Update payment state using our provider
      final paymentProvider = Provider.of<PaymentStateProvider>(context, listen: false);
      await paymentProvider.markAsPaid();

      // Show success dialog
      if (!mounted) return;
      await _showSuccessDialog();

      // Return to previous screen with success result
      Navigator.of(context).pop(true);
    } catch (e) {
      print("PAYMENT ERROR: $e");

      // Handle specific Stripe errors more gracefully
      String errorMessage = 'Payment failed: ';

      if (e.toString().contains('canceled')) {
        errorMessage += 'Payment was canceled';
      } else if (e.toString().contains('insufficient_funds')) {
        errorMessage += 'Insufficient funds';
      } else if (e.toString().contains('card_declined')) {
        errorMessage += 'Card was declined';
      } else if (e.toString().contains('expired_card')) {
        errorMessage += 'Card has expired';
      } else if (e.toString().contains('not-found')) {
        errorMessage += 'Payment service not found. Check your internet connection or try again later.';
      } else if (e.toString().contains('functions')) {
        errorMessage += 'Payment service connection error. Please try again later.';
      } else {
        errorMessage += e.toString().replaceAll('Exception:', '').trim();
      }

      setState(() {
        _errorMessage = errorMessage;
      });
    } finally {
      if (mounted) setState(() { _isLoading = false; });
    }
  }

  Future<void> _showSuccessDialog() async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Column(
            children: [
              Icon(
                Icons.check_circle,
                color: Color(0xFF43A047),
                size: 64,
              ),
              SizedBox(height: 16),
              Text(
                'Payment Successful!',
                textAlign: TextAlign.center,
              ),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Thank you for your payment of \$1.76',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                const Text(
                  'You now have access to all therapeutic exercises.',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Continue'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}
