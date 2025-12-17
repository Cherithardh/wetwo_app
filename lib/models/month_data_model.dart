import 'package:wetwo_app/models/calendar_day_model.dart';

class MonthData {
  final List<CalendarDayModel> days;
  final int firstDayWeekday; 

  MonthData({
    required this.days,
    required this.firstDayWeekday,
  });
}