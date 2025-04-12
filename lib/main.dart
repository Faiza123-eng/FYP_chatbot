import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'wrapper.dart';
import 'HomeScreen.dart';

const firebaseOptions = FirebaseOptions(
  apiKey: "AIzaSyD_NhvHwU8VWUDnjeEiJ3TO41m1DEkjcNY",
  appId: "1:629924598626:android:e54d17b1d2b5896ba9d23b",
  messagingSenderId: "629924598626",
  projectId: "heartheard-d4c6e",
  authDomain: "heartheard-d4c6e.firebaseapp.com",
  storageBucket: "heartheard-d4c6e.appspot.com",
);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: firebaseOptions);
  runApp(const HeartHeardApp());
}

class HeartHeardApp extends StatelessWidget {
  const HeartHeardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Heart Heard',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: const Wrapper(),  // Set Wrapper as the initial screen
      routes: {
        '/home': (context) => const HomeScreen(),  // Define the '/home' route here
      },
    );
  }
}
