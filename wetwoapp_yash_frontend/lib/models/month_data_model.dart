import 'package:wetwoapp_yash_frontend/models/calendar_day_model.dart';

class MonthData {
  final List<CalendarDayModel> days;
  final int firstDayWeekday; 

  MonthData({
    required this.days,
    required this.firstDayWeekday,
  });
}