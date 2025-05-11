// //Integrated one
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:heartheard/Splash_Screen.dart';
import 'package:heartheard/login.dart';
import 'package:heartheard/subscription_screen.dart';
import 'HomeScreen.dart';

const firebaseOptions = FirebaseOptions(
  apiKey: "AIzaSyD_NhvHwU8VWUDnjeEiJ3TO41m1DEkjcNY",
  appId: "1:629924598626:android:e54d17b1d2b5896ba9d23b",
  messagingSenderId: "629924598626",
  projectId: "heartheard-d4c6e",
  authDomain: "heartheard-d4c6e.firebaseapp.com",
  storageBucket: "heartheard-d4c6e.appspot.com",
);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase once
  await _initializeFirebase();

  // Initialize Stripe only for mobile platforms
  if (!kIsWeb) {
    try {
      Stripe.publishableKey = 'pk_test_51RGPxOCONv1mRkVJggfZ7SIxHuklNmUgs2KocAgTvvzVyck6hmX79xU9MfSUdbhjqsR0nPq9ztGEockULATjuacJ00XRpdDuzK';
      await Stripe.instance.applySettings();
      print("Stripe initialized successfully");
    } catch (e) {
      print("Stripe initialization error: $e");
      // Continue with app launch even if Stripe fails
    }
  }

  runApp(const HeartHeardApp());
}

// Helper function to initialize Firebase safely
Future<FirebaseApp> _initializeFirebase() async {
  FirebaseApp app;
  try {
    app = await Firebase.initializeApp(options: firebaseOptions);
    print("Firebase initialized: ${app.name}");
  } on FirebaseException catch (e) {
    if (e.code == 'duplicate-app') {
      app = Firebase.app();
      print("Using existing Firebase app: ${app.name}");
    } else {
      rethrow; // Let other unexpected errors bubble up
    }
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
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFF1B5E3A)),
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => LoginPage(),
        '/home': (context) => const HomeScreen(),
        '/subscription': (context) => const SubscriptionScreen(),
      },
    );
  }
}



