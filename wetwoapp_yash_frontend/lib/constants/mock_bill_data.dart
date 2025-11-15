import 'package:flutter/material.dart';
import 'package:wetwoapp_yash_frontend/models/bill_info_model.dart';
import 'package:wetwoapp_yash_frontend/models/calendar_day_model.dart';

const _netflix = BillInfoModel(
  name: "Netflix",
  amount: 649,
  iconAsset: "assets/netflix.png",
  dotColor: Colors.red,
);
const _airtel = BillInfoModel(
  name: "Spotify",
  amount: 129,
  iconAsset: "assets/airtel.png",
  dotColor: Colors.green,
);
const _bank = BillInfoModel(
  name: "Bank",
  amount: 1722,
  iconAsset: "assets/bank.svg",
  dotColor: Colors.yellow,
);

final double mockTotalBillAmount = 2500;

final List<CalendarDayModel> mockCalendarData = [
  CalendarDayModel(dayNumber: 1),
  CalendarDayModel(dayNumber: 2),
  CalendarDayModel(dayNumber: 3, bills: [_netflix, _airtel]),
  CalendarDayModel(dayNumber: 4),
  CalendarDayModel(dayNumber: 5),
  CalendarDayModel(dayNumber: 6),
  CalendarDayModel(dayNumber: 7, bills: [_airtel]),
  CalendarDayModel(dayNumber: 8),
  CalendarDayModel(dayNumber: 9),
  CalendarDayModel(dayNumber: 10),
  CalendarDayModel(dayNumber: 11, bills: [_netflix, _airtel, _bank]),
  CalendarDayModel(dayNumber: 12),
  CalendarDayModel(dayNumber: 13),
  CalendarDayModel(dayNumber: 14),
  CalendarDayModel(dayNumber: 15),
  CalendarDayModel(dayNumber: 16, bills: [_netflix, _bank]),
  CalendarDayModel(dayNumber: 17),
  CalendarDayModel(dayNumber: 18),
  CalendarDayModel(dayNumber: 19),
  CalendarDayModel(dayNumber: 20),
  CalendarDayModel(dayNumber: 21, isToday: true),
  CalendarDayModel(dayNumber: 22),
  CalendarDayModel(dayNumber: 23),
  CalendarDayModel(dayNumber: 24),
  CalendarDayModel(dayNumber: 25, bills: [_netflix]),
  CalendarDayModel(dayNumber: 26),
  CalendarDayModel(dayNumber: 27, bills: [_airtel, _netflix, _bank, _airtel]),
  CalendarDayModel(dayNumber: 28),
  CalendarDayModel(dayNumber: 29),
  CalendarDayModel(dayNumber: 30),
  CalendarDayModel(dayNumber: 31),
];
