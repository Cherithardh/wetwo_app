import 'package:wetwo_app/constants/mock_data.dart';
import 'package:wetwo_app/models/monthly_contri_model.dart';
import 'package:wetwo_app/models/goals_model.dart';

abstract class GoalsRepository {
  Future<MonthlyContributionModel> fetchMonthlyContribution();
  Future<List<GoalsModel>> fetchGoals();
}

class MockGoalsRepository implements GoalsRepository {
  @override
  Future<MonthlyContributionModel> fetchMonthlyContribution() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return mockContributionData;
  }

  @override
  Future<List<GoalsModel>> fetchGoals() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return mockGoalsData;
  }
}
