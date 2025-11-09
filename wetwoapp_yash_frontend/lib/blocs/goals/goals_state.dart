import 'package:wetwoapp_yash_frontend/models/goals_model.dart';
import 'package:wetwoapp_yash_frontend/models/monthly_contri_model.dart';

abstract class GoalsState {}

class GoalsInitial extends GoalsState {}

class GoalsLoading extends GoalsState {}

class GoalsLoadSuccess extends GoalsState {
  final MonthlyContributionModel contribution;
  final List<GoalsModel> goals;

  GoalsLoadSuccess({required this.contribution, required this.goals});
}

class GoalsLoadFailure extends GoalsState {
  final String error;

  GoalsLoadFailure(this.error);
}
