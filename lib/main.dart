import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:islam/firstsplashscreen.dart';

// islam Firebase project in muhammadfarhansadi8@gmaill.com
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
      options: const FirebaseOptions(
    apiKey: 'AIzaSyD1w56e-2xBp4kPcVrofhz-tRJQn14OzS0',
    appId: 'id',
    messagingSenderId: 'sendid',
    projectId: 'myapp',
    storageBucket: 'myapp-b9yt18.appspot.com',
  ));

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FirstSplash(),
    );
  }
}
