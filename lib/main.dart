import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wetwo_app/repositories/bills_repository.dart';
import 'package:wetwo_app/repositories/goals_repository.dart';
import 'package:wetwo_app/screens/main_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<GoalsRepository>(
          create: (context) => MockGoalsRepository(),
        ),
        RepositoryProvider<BillsRepository>(
          create: (context) => MockBillRepository(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Goals App',
        theme: ThemeData.dark(useMaterial3: true).copyWith(
          textTheme: ThemeData.dark().textTheme.apply(
            fontFamily: 'HelveticaNeue',
          ),
        ),
        home: MainScreen(),
      ),
    );
  }
}
