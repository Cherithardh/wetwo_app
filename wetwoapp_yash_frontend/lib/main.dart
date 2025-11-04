import 'package:flutter/material.dart';
import 'package:wetwoapp_yash_frontend/screens/goals_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'WeTwoApp-Yash',
      home: GoalsScreen(),
    );
  }
}
