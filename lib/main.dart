import 'dart:async';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:heartheard/Splash_Screen.dart';
import 'package:heartheard/login.dart';
import 'package:heartheard/subscription_screen.dart';
import 'HomeScreen.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:provider/provider.dart';
import 'favorites_provider.dart';
import 'payment_state_provider.dart';  // Added import for PaymentStateProvider

// Firebase configuration
const firebaseOptions = FirebaseOptions(
  apiKey: "AIzaSyD_NhvHwU8VWUDnjeEiJ3TO41m1DEkjcNY",
  appId: "1:629924598626:android:e54d17b1d2b5896ba9d23b",
  messagingSenderId: "629924598626",
  projectId: "heartheard-d4c6e",
  authDomain: "heartheard-d4c6e.firebaseapp.com",
  storageBucket: "heartheard-d4c6e.appspot.com",
);

// Stripe configuration
const stripePublishableKey = 'pk_test_51RGPxOCONv1mRkVJggfZ7SIxHuklNmUgs2KocAgTvvzVyck6hmX79xU9MfSUdbhjqsR0nPq9ztGEockULATjuacJ00XRpdDuzK';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase with proper error handling
  await initializeFirebase();

  // Initialize Stripe (Skip for web)
  if (!kIsWeb) {
    try {
      Stripe.publishableKey = stripePublishableKey;
      Stripe.merchantIdentifier = 'merchant.com.heartheard';
      Stripe.urlScheme = 'heartheard';
      await Stripe.instance.applySettings();
      print("Stripe initialized successfully");
    } catch (e) {
      print("Stripe initialization error: $e");
    }
  } else {
    print("Running on web platform - skipping Stripe mobile initialization");
  }

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FavoritesProvider()),
        ChangeNotifierProvider(create: (_) => PaymentStateProvider()),
      ],
      child: const HeartHeardApp(),
    ),
  );
}

Future<FirebaseApp> initializeFirebase() async {
  FirebaseApp app;
  try {
    try {
      app = Firebase.app();
      print("Using existing Firebase app: ${app.name}");
    } catch (e) {
      app = await Firebase.initializeApp(options: firebaseOptions);
      print("Firebase initialized: ${app.name}");
    }

    try {
      final functions = FirebaseFunctions.instanceFor(region: 'us-central1');
      print("Firebase Functions initialized in region: us-central1");

      print("Testing Firebase Functions connectivity...");
      await functions.httpsCallable('testConnection').call({})
          .timeout(const Duration(seconds: 5), onTimeout: () {
        print("Firebase Functions connectivity test timed out");
        throw TimeoutException("Function call timed out");
      }).catchError((error) {
        print("Firebase Functions test error (expected): $error");
      });

      print("Firebase Functions connectivity test completed");
    } catch (e) {
      print("Warning: Firebase Functions initialization issue: $e");
    }

  } on FirebaseException catch (e) {
    if (e.code == 'duplicate-app') {
      app = Firebase.app();
      print("Using existing Firebase app: ${app.name}");
    } else {
      print("Firebase initialization error: ${e.message}");
      rethrow;
    }
  } catch (e) {
    print("Unknown error initializing Firebase: $e");
    rethrow;
  }
  return app;
}

class HeartHeardApp extends StatelessWidget {
  const HeartHeardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HeartHeard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1B5E3A)),
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginPage(),
        '/home': (context) => const HomeScreen(),
        '/subscription': (context) => const SubscriptionScreen(),
      },
    );
  }
}
