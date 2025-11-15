import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wetwoapp_yash_frontend/blocs/bills/bills_event.dart';
import 'package:wetwoapp_yash_frontend/blocs/bills/bills_state.dart';
import 'package:wetwoapp_yash_frontend/models/month_data_model.dart';
import 'package:wetwoapp_yash_frontend/repositories/bills_repository.dart';

class BillsBloc extends Bloc<BillsEvent, BillsState> {
  final BillsRepository _billsRepository;

  BillsBloc({required BillsRepository billsRepository})
    : _billsRepository = billsRepository,
      super(BillsInitial()) {
    on<BillsScreenInitial>(_onMonthLoaded);
  }

  Future<void> _onMonthLoaded(
    BillsScreenInitial event,
    Emitter<BillsState> emit,
  ) async {
    emit(BillsLoading());
    try {
      final results = await Future.wait([
        _billsRepository.fetchMonthData(event.month),
        _billsRepository.fetchTotalMonthAmount(event.month),
      ]);

      final monthData = results[0] as MonthData;
      final totalAmount = results[1] as double;

      emit(
        BillsLoadSuccess(
          calendarDays: monthData.days,
          totalMonthAmount: totalAmount,
          firstDayWeekday: monthData.firstDayWeekday,
          offset: (monthData.firstDayWeekday + 6)%7
        ),
      );
    } catch (e) {
      emit(BillsLoadFailure(e.toString()));
    }
  }
}

class BillRepository {}
