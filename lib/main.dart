import 'package:flutter/material.dart';
import 'package:passger/ui/screens/auth_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const PasswordManagerApp());
}

class PasswordManagerApp extends StatelessWidget {
  const PasswordManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Password Manager',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFAA3929)),
        useMaterial3: true,
        fontFamily: 'Inter', // Custom font placeholder
      ),
      home: const AuthScreen(),
    );
  }
}
