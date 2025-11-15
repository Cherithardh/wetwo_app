import 'package:wetwoapp_yash_frontend/constants/mock_bill_data.dart';
import 'package:wetwoapp_yash_frontend/models/month_data_model.dart';

abstract class BillsRepository {
  Future<MonthData> fetchMonthData(DateTime month);
  Future<double> fetchTotalMonthAmount(DateTime month);
}

class MockBillRepository implements BillsRepository {
  @override
  Future<MonthData> fetchMonthData(DateTime month) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final firstDay = DateTime(month.year, month.month, 1).weekday;
    return MonthData(
      days: mockCalendarData,
      firstDayWeekday: firstDay,
    );
  }

  @override
  Future<double> fetchTotalMonthAmount(DateTime month) async {
    await Future.delayed(const Duration(milliseconds: 100));
    return mockTotalBillAmount;
  }
}