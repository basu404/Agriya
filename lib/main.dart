import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:sihproject/screens/signin_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
      options: const FirebaseOptions(
          apiKey: "AIzaSyACy1m9njcveIN8tFGOEMZasJ814iXuUz0",
          appId: "1:994797842172:android:20a43a6cbf46b9e08b7179",
          messagingSenderId: "994797842172",
          projectId: "authentication-c33de"));

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aigriya',
      debugShowCheckedModeBanner: false, // Disable the debug banner
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const SignInScreen(),
    );
  }
}
