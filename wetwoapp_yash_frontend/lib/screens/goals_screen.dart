import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:wetwoapp_yash_frontend/blocs/goals/goals_bloc.dart';
import 'package:wetwoapp_yash_frontend/blocs/goals/goals_event.dart';
import 'package:wetwoapp_yash_frontend/blocs/goals/goals_state.dart';
import 'package:wetwoapp_yash_frontend/repositories/goals_repository.dart';
import 'package:wetwoapp_yash_frontend/widgets/goal_card.dart';
import 'package:wetwoapp_yash_frontend/widgets/monthly_contribution_card.dart';

class GoalsScreen extends StatefulWidget {
  const GoalsScreen({super.key});

  @override
  State<GoalsScreen> createState() => _GoalsScreenState();
}

class _GoalsScreenState extends State<GoalsScreen> {
  int _selectedIndex = 1;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          GoalsBloc(goalsRepository: context.read<GoalsRepository>())
            ..add(GoalsScreenInitial()),
      child: SafeArea(
        child: Scaffold(
          backgroundColor: Color(0xFF010101),
          appBar: AppBar(
            actionsPadding: EdgeInsets.all(4),
            title: Text(
              'Goal Planning',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w500, letterSpacing: 0.2),
            ),
            backgroundColor: Color(0xFF010101),
            leading: IconButton(
              onPressed: () {},
              icon: SvgPicture.asset(
                'assets/menu-button.svg',
                width: 24,
                height: 24,
                colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
              ),
              padding: EdgeInsets.all(12),
              style: IconButton.styleFrom(
                backgroundColor: const Color(0xFF2F2F39),
                shape: const CircleBorder(),
              ),
            ),
            actions: [
              IconButton(
                icon: SvgPicture.asset(
                  'assets/user-button.svg',
                  width: 24,
                  height: 24,
                  colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
                ),
                onPressed: () {},
                padding: EdgeInsets.all(12),
                style: IconButton.styleFrom(
                  backgroundColor: const Color(0xFF2F2F39),
                  shape: const CircleBorder(),
                ),
              ),
            ],
            toolbarHeight: 70,
            surfaceTintColor: Color(0xFF010101),
          ),
          body: _buildGoalsBody(),
          bottomNavigationBar: BottomAppBar(
            color: Color(0xFF010101),
            surfaceTintColor: Color(0xFF010101),
            padding:
                const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
            height: 80,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildNavItem(
                  asset: 'assets/home.svg',
                  index: 0,
                ),
                _buildNavItem(
                  asset: 'assets/goals.svg',
                  index: 1,
                  label: "Goals",
                ),
                _buildNavItem(
                  asset: 'assets/bill.svg',
                  index: 2,
                ),
                _buildNavItem(
                  asset: 'assets/wallet.svg',
                  index: 3,
                ),
                _buildNavItem(
                  asset: 'assets/add-button.svg',
                  index: 4,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required String asset,
    required int index,
    String? label,
  }) {
    final bool isSelected = _selectedIndex == index;
    final Color inactiveColor = Colors.grey;

    return InkWell(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
        // TODO: Handle navigation logic (e.g., PageView or IndexedStack)
      },
      borderRadius: BorderRadius.circular(30),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        height: 50,
        width: isSelected ? (label != null ? 100 : 50) : 50,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              asset,
              width: 24,
              height: 24,
              colorFilter: ColorFilter.mode(
                isSelected ? Colors.black : inactiveColor,
                BlendMode.srcIn,
              ),
            ),
            if (isSelected && label != null)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: Text(
                    label,
                    style: TextStyle(
                      color: isSelected ? Colors.black : Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.clip,
                  ),
                ),
              ),
          ],
        ),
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
          return Center(child: Text("Error: ${state.error}"));
        }
        if (state is GoalsLoadSuccess) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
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
        return const Center(child: Text("Something went wrong"));
      },
    );
  }
}