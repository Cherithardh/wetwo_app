import 'package:flutter/material.dart';
import 'package:wetwo_app/models/calendar_day_model.dart';
import 'package:wetwo_app/Screens/bills/components/bill_circle.dart';

class CalendarGrid extends StatelessWidget {
  final List<CalendarDayModel> days;
  final int offset;
  final void Function(CalendarDayModel day)? onDayTap;

  const CalendarGrid({
    super.key,
    required this.days,
    required this.offset,
    this.onDayTap,
  });

  @override
  Widget build(BuildContext context) {
    final int contentCells = offset + days.length;
    final int totalCells = (contentCells / 7).ceil() * 7;
    final int rows = (contentCells / 7).ceil();

    const List<String> dayNames = [
      "Mon",
      "Tue",
      "Wed",
      "Thu",
      "Fri",
      "Sat",
      "Sun",
    ];

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: dayNames
              .map(
                (day) => Expanded(
                  child: Center(
                    child: Text(
                      day,
                      style: const TextStyle(
                        color: Color(0x4DFFFFFF),
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 20),
        GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: totalCells,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            mainAxisSpacing: rows == 5 ? 14 : 8,
            crossAxisSpacing: 4.0,
            childAspectRatio: 1,
          ),
          itemBuilder: (context, index) {
            if (index < offset || index >= contentCells) {
              return Container(
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(40),
                  border: Border.all(color: Color(0xFF1D1B1A)),
                ),
                alignment: Alignment.center,
              );
            }
            final day = days[index - offset];
            return BillCircle(
              dayNumber: day.dayNumber,
              state: _getBillCircleState(day),
              bills: day.bills,
              onTap: day.bills.isNotEmpty ? () => onDayTap?.call(day) : null,
            );
          },
        ),
      ],
    );
  }

  BillCircleState _getBillCircleState(CalendarDayModel day) {
    if (day.dayNumber == 21) return BillCircleState.today;
    if (day.isToday) return BillCircleState.today;

    if (day.bills.isEmpty) return BillCircleState.noBill;
    if (day.bills.length == 1) return BillCircleState.singleBill;

    return BillCircleState.multipleBills;
  }
}
