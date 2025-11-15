import 'package:wetwoapp_yash_frontend/models/calendar_day_model.dart';

abstract class BillsState {}

class BillsInitial extends BillsState {}

class BillsLoading extends BillsState {}

class BillsLoadSuccess extends BillsState {
  final List<CalendarDayModel> calendarDays;
  final double totalMonthAmount;
  final int firstDayWeekday;
  final int offset;
  
  BillsLoadSuccess({
    required this.calendarDays,
    required this.totalMonthAmount,
    required this.firstDayWeekday,
    required this.offset
  });
}

class BillsLoadFailure extends BillsState {
  final String error;
  BillsLoadFailure(this.error);
}