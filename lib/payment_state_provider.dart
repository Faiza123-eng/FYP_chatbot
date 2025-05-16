import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

// A provider to manage payment state throughout the app
class PaymentStateProvider extends ChangeNotifier {
  bool _hasPaid = false;

  bool get hasPaid => _hasPaid;

  // Initialize the provider by loading state from persistent storage
  PaymentStateProvider() {
    _loadPaymentState();
  }

  // Load payment state from SharedPreferences
  Future<void> _loadPaymentState() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _hasPaid = prefs.getBool('hasPaid') ?? false;
      notifyListeners();
    } catch (e) {
      print('Error loading payment state: $e');
    }
  }

  // Update payment state when a successful payment is made
  Future<void> markAsPaid() async {
    _hasPaid = true;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('hasPaid', true);
    } catch (e) {
      print('Error saving payment state: $e');
    }
  }

  // Reset payment state (for testing or if subscription expires)
  Future<void> resetPaymentState() async {
    _hasPaid = false;
    notifyListeners();

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('hasPaid', false);
    } catch (e) {
      print('Error resetting payment state: $e');
    }
  }
}