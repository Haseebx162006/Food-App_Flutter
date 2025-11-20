import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:revision/pages/BottomNav.dart';
import 'package:revision/pages/HomePage.dart';
import 'package:revision/pages/LoginPage.dart';
import 'package:revision/pages/SignupPage.dart';

void main() {
  runApp(ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Signuppage());
  }
}
