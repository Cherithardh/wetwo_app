import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wetwo_app/repositories/bills_repository.dart';
import 'package:wetwo_app/repositories/goals_repository.dart';
import 'package:wetwo_app/backend/supabase_config.dart';
import 'Screens/onboarding/screen_1.dart'; // Changed to open on onboarding screen

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: SupabaseConfig.url,
    anonKey: SupabaseConfig.anonKey,
  );

  runApp(const MyApp());
}

final supabase = Supabase.instance.client;

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<BillsRepository>(
          create: (context) => MockBillRepository(),
        ),
        RepositoryProvider<GoalsRepository>(
          create: (context) => MockGoalsRepository(),
        ),
      ],
      child: MaterialApp(
        title: 'Expense Tracker',
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark().copyWith(scaffoldBackgroundColor: Colors.black),
        home: const OnboardingScreen1(), // Changed to open on onboarding screen
      ),
    );
  }
}
