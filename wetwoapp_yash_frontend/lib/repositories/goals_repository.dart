import 'package:wetwoapp_yash_frontend/constants/mock_data.dart';
import 'package:wetwoapp_yash_frontend/models/monthly_contri_model.dart';
import '../models/goals_model.dart';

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