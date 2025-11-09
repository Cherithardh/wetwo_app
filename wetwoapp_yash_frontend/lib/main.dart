import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wetwoapp_yash_frontend/repositories/goals_repository.dart';
import 'package:wetwoapp_yash_frontend/screens/goals_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<GoalsRepository>(
      create: (context) => MockGoalsRepository(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Goals App',
        theme: ThemeData.dark(useMaterial3: true),
        home: GoalsScreen(),
      ),
    );
  }
}
