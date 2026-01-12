import 'package:flutter/material.dart';
import 'package:wetwo_app/models/bill_info_model.dart';
import 'package:wetwo_app/models/calendar_day_model.dart';
import 'package:wetwo_app/constants/app_icons.dart';

const _netflix = BillInfoModel(
  name: "Netflix",
  amount: 649,
  iconAsset: AppIcons.categoryMovie, // Replaced: merchantNetflix deleted
  dotColor: Colors.red,
);
const _spotify = BillInfoModel(
  name: "Spotify",
  amount: 129,
  iconAsset: AppIcons.merchantGoogle, // SVG exists
  dotColor: Colors.green,
);
const _bank = BillInfoModel(
  name: "Bank",
  amount: 1722,
  iconAsset: AppIcons.categoryBuilding, // Replaced: merchantApple deleted
  dotColor: Colors.yellow,
);
const _electricity = BillInfoModel(
  name: "Electricity",
  amount: 2500,
  iconAsset: AppIcons.billThunder, // Replaced: merchantSwiggy deleted
  dotColor: Colors.orange,
);
const _internet = BillInfoModel(
  name: "Internet",
  amount: 999,
  iconAsset: AppIcons.categoryBrowser, // Replaced: merchantYoutube deleted
  dotColor: Colors.blue,
);

final double mockTotalBillAmount = 2500;

// Generate mock calendar data for a specific month
List<CalendarDayModel> getMockCalendarDataForMonth(int month) {
  final daysInMonth = DateTime(DateTime.now().year, month + 1, 0).day;
  final List<CalendarDayModel> days = [];

  for (int day = 1; day <= daysInMonth; day++) {
    List<BillInfoModel> bills = [];

    // Add predictable bills based on day number
    if (day == 1) {
      bills = [_netflix, _internet];
    } else if (day == 5 || day == 6) {
      bills = [_spotify];
    } else if (day == 10 || day == 11) {
      bills = [_electricity, _bank];
    } else if (day == 15) {
      bills = [_netflix, _spotify, _bank];
    } else if (day == 20) {
      bills = [_internet];
    } else if (day == 25) {
      bills = [_netflix];
    } else if (day == 28 && daysInMonth >= 28) {
      bills = [_spotify, _netflix, _bank, _electricity];
    }

    days.add(CalendarDayModel(dayNumber: day, bills: bills));
  }

  return days;
}

final List<CalendarDayModel> mockCalendarData = [
  CalendarDayModel(dayNumber: 1, bills: [_netflix, _internet]),
  CalendarDayModel(dayNumber: 2),
  CalendarDayModel(dayNumber: 3, bills: [_netflix, _spotify]),
  CalendarDayModel(dayNumber: 4),
  CalendarDayModel(dayNumber: 5, bills: [_spotify]),
  CalendarDayModel(dayNumber: 6),
  CalendarDayModel(dayNumber: 7, bills: [_spotify]),
  CalendarDayModel(dayNumber: 8),
  CalendarDayModel(dayNumber: 9),
  CalendarDayModel(dayNumber: 10, bills: [_electricity, _bank]),
  CalendarDayModel(dayNumber: 11, bills: [_netflix, _spotify, _bank]),
  CalendarDayModel(dayNumber: 12),
  CalendarDayModel(dayNumber: 13),
  CalendarDayModel(dayNumber: 14),
  CalendarDayModel(dayNumber: 15, bills: [_netflix, _spotify, _bank]),
  CalendarDayModel(dayNumber: 16, bills: [_netflix, _bank]),
  CalendarDayModel(dayNumber: 17),
  CalendarDayModel(dayNumber: 18),
  CalendarDayModel(dayNumber: 19),
  CalendarDayModel(dayNumber: 20, bills: [_internet]),
  CalendarDayModel(dayNumber: 21, isToday: true),
  CalendarDayModel(dayNumber: 22),
  CalendarDayModel(dayNumber: 23),
  CalendarDayModel(dayNumber: 24),
  CalendarDayModel(dayNumber: 25, bills: [_netflix]),
  CalendarDayModel(dayNumber: 26),
  CalendarDayModel(dayNumber: 27, bills: [_spotify, _netflix, _bank, _spotify]),
  CalendarDayModel(
    dayNumber: 28,
    bills: [_spotify, _netflix, _bank, _electricity],
  ),
  CalendarDayModel(dayNumber: 29),
  CalendarDayModel(dayNumber: 30),
  CalendarDayModel(dayNumber: 31),
];
