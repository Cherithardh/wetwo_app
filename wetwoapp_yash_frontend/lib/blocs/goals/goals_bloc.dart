import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wetwoapp_yash_frontend/blocs/goals/goals_event.dart';
import 'package:wetwoapp_yash_frontend/blocs/goals/goals_state.dart';
import 'package:wetwoapp_yash_frontend/models/goals_model.dart';
import 'package:wetwoapp_yash_frontend/models/monthly_contri_model.dart';
import 'package:wetwoapp_yash_frontend/repositories/goals_repository.dart';

class GoalsBloc extends Bloc<GoalsEvent, GoalsState> {
  final GoalsRepository _goalsRepository;
  GoalsBloc({required GoalsRepository goalsRepository})
    : _goalsRepository = goalsRepository,
      super(GoalsInitial()) {
    on<GoalsScreenInitial>(_onGoalsScreenInitial);
  }

  Future<void> _onGoalsScreenInitial(
    GoalsScreenInitial event,
    Emitter<GoalsState> emit,
  ) async {
    emit(GoalsLoading());

    try {
      final results = await Future.wait([
        _goalsRepository.fetchMonthlyContribution(),
        _goalsRepository.fetchGoals(),
      ]);
      final contribution = results[0] as MonthlyContributionModel;
      final goals = results[1] as List<GoalsModel>;
      emit(GoalsLoadSuccess(contribution: contribution, goals: goals));
    } catch (e) {
      emit(GoalsLoadFailure(e.toString()));
    }
  }
}
