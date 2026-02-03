// Flutter SDK
import 'package:flutter/material.dart';

// External packages
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// Local imports - backend/config
import 'package:wetwo_app/backend/supabase_config.dart';

// Local imports - design system
import 'package:wetwo_app/Design System/colors.dart';

// Local imports - repositories
import 'package:wetwo_app/repositories/bills_repository.dart';
import 'package:wetwo_app/repositories/goals_repository.dart';

// Local imports - screens
import 'package:wetwo_app/Screens/splash_screen.dart';
import 'package:wetwo_app/Screens/main_screen.dart';
import 'package:wetwo_app/Screens/onboarding/user_data_screen.dart';

/// Global Supabase client instance.
/// Access this from anywhere in the app for database/auth operations.
final supabase = Supabase.instance.client;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: SupabaseConfig.url,
    anonKey: SupabaseConfig.anonKey,
  );

  runApp(const MyApp());
}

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
        title: 'WeTwo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: AppColors.background,
        ),
        home: const MainScreen(),
      ),
    );
  }
}
