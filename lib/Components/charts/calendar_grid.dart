import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:wetwo_app/models/calendar_day_model.dart';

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
            return CalendarDayCell(
              day: day,
              onTap: day.bills.isNotEmpty ? () => onDayTap?.call(day) : null,
            );
          },
        ),
      ],
    );
  }
}

class CalendarDayCell extends StatelessWidget {
  final CalendarDayModel day;
  final VoidCallback? onTap;

  const CalendarDayCell({super.key, required this.day, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: day.isToday
              ? Color(0xFF7F80E4)
              : day.hasMultipleBills
              ? const Color(
                  0xFF151419,
                ) // Use solid color instead of missing image
              : const Color(0xFF151419),
          borderRadius: BorderRadius.circular(40),
        ),
        child: day.hasMultipleBills
            ? _buildMultiBillView(day)
            : day.hasSingleBill
            ? _buildSingleBillView(day)
            : _buildEmptyDayView(day),
      ),
    );
  }

  Widget _buildEmptyDayView(CalendarDayModel day) {
    return Text(
      day.dayNumber.toString(),
      style: TextStyle(
        color: day.isToday ? Colors.white : Color(0xFF646470),
        fontSize: 14,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildSingleBillView(CalendarDayModel day) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(
          day.bills[0].iconAsset,
          height: 24,
          colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
        ),
      ],
    );
  }

  Widget _buildMultiBillView(CalendarDayModel day) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(height: 8),
        Text(
          day.dayNumber.toString(),
          style: TextStyle(
            color: day.isToday ? Colors.white : Color(0xFF646470),
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 2),
        // Placeholder: colored dots indicating number of bills
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            day.bills.length > 4 ? 4 : day.bills.length,
            (i) => Container(
              width: 4,
              height: 4,
              margin: const EdgeInsets.symmetric(horizontal: 1),
              decoration: const BoxDecoration(
                color: Color(0xFF7F80E4),
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
