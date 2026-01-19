import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Blocs
import 'package:wetwo_app/blocs/goals/goals_bloc.dart';
import 'package:wetwo_app/blocs/goals/goals_event.dart';
import 'package:wetwo_app/blocs/goals/goals_state.dart';

// Repositories
import 'package:wetwo_app/repositories/goals_repository.dart';

// Components
import 'package:wetwo_app/Components/cards/goal_card.dart';
import 'package:wetwo_app/Components/cards/monthly_contribution_card.dart';

class GoalsScreen extends StatefulWidget {
  const GoalsScreen({super.key});

  @override
  State<GoalsScreen> createState() => _GoalsScreenState();
}

class _GoalsScreenState extends State<GoalsScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          GoalsBloc(goalsRepository: context.read<GoalsRepository>())
            ..add(GoalsScreenInitial()),
      child: Container(
        color: const Color(0xFF010101),
        child: _buildGoalsBody(),
      ),
    );
  }

  Widget _buildGoalsBody() {
    return BlocBuilder<GoalsBloc, GoalsState>(
      builder: (context, state) {
        if (state is GoalsLoading || state is GoalsInitial) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is GoalsLoadFailure) {
          return Center(
            child: Text(
              "Error: ${state.error}",
              style: TextStyle(color: Colors.white),
            ),
          );
        }
        if (state is GoalsLoadSuccess) {
          return SingleChildScrollView(
            padding: const EdgeInsets.only(
              left: 20,
              right: 20,
              top: 14,
              bottom: 20,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MonthlyContributionCard(data: state.contribution),
                const SizedBox(height: 40),
                const Text(
                  "Your Goals",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 16),
                ListView.builder(
                  itemCount: state.goals.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final goal = state.goals[index];
                    return GoalCard(goal: goal);
                  },
                ),
                const SizedBox(height: 100),
              ],
            ),
          );
        }
        return const Center(
          child: Text(
            "Something went wrong",
            style: TextStyle(color: Colors.white),
          ),
        );
      },
    );
  }
}
