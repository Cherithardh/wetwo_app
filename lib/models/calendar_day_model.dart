import 'bill_info_model.dart';

class CalendarDayModel {
  final int dayNumber;
  final List<BillInfoModel> bills;
  final bool isCurrentMonth;
  final bool isToday;
  
  const CalendarDayModel({
    required this.dayNumber,
    this.bills = const [],
    this.isCurrentMonth = true,
    this.isToday = false,
  });

  bool get isEmpty => bills.isEmpty;
  bool get hasSingleBill => bills.length == 1;
  bool get hasMultipleBills => bills.length > 1;

  double get totalAmount {
    return bills.fold(0.0, (sum, bill) => sum + bill.amount);
  }
}