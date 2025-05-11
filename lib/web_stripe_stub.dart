// This file provides stub implementations of Stripe classes for web platform
// to prevent compilation errors

import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

// Stub classes to make imports work on web
class CardEditController {
  bool get complete => false;
}

class BillingDetails {
  final String? name;
  final String? email;

  BillingDetails({this.name, this.email});
}

class CardField extends StatelessWidget {
  final CardEditController? controller;
  final InputDecoration? decoration;
  final Function(dynamic)? onCardChanged;

  const CardField({
    super.key,
    this.controller,
    this.decoration,
    this.onCardChanged,
  });

  @override
  Widget build(BuildContext context) {
    // This is just a stub widget that won't actually be used on web
    return Container();
  }
}

// Stub classes for Stripe
class Stripe {
  static String publishableKey = '';
  static Stripe instance = Stripe();

  Future<void> applySettings() async {}
  Future<dynamic> confirmPayment({String? paymentIntentClientSecret, dynamic data}) async {
    throw UnimplementedError('Stripe payments not supported on web');
  }
}

class PaymentMethodParams {
  static dynamic card({dynamic paymentMethodData}) {
    return null;
  }
}

class PaymentMethodData {
  final BillingDetails? billingDetails;

  PaymentMethodData({this.billingDetails});
}

class PaymentIntentsStatus {
  static const String Succeeded = 'succeeded';
}