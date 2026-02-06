import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:wetwo_app/Design%20System/colors.dart';

class AdaptiveDatePicker {
  static Future<void> selectDate({
    required BuildContext context,
    DateTime? initialDate,
    DateTime? minDate,
    DateTime? maxDate,
    required Function(DateTime) onDateSelected,
  }) async {
    final DateTime start = initialDate ?? DateTime.now();
    final DateTime first = minDate ?? DateTime(1900);
    final DateTime last = maxDate ?? DateTime(2100);

    if (Platform.isIOS) {
      await _showCupertinoDatePicker(
        context,
        start,
        first,
        last,
        onDateSelected,
      );
    } else {
      await _showMaterialDatePicker(
        context,
        start,
        first,
        last,
        onDateSelected,
      );
    }
  }

  static Future<void> selectDateTime({
    required BuildContext context,
    DateTime? initialDateTime,
    DateTime? minDateTime,
    DateTime? maxDateTime,
    required Function(DateTime) onDateTimeSelected,
  }) async {
    final DateTime start = initialDateTime ?? DateTime.now();
    final DateTime first = minDateTime ?? DateTime(1900);
    final DateTime last = maxDateTime ?? DateTime(2100);

    if (Platform.isIOS) {
      await _showCupertinoDatePicker(
        context,
        start,
        first,
        last,
        onDateTimeSelected,
        mode: CupertinoDatePickerMode.dateAndTime,
      );
    } else {
      await _showMaterialDateTimePicker(
        context,
        start,
        first,
        last,
        onDateTimeSelected,
      );
    }
  }

  static Future<void> _showCupertinoDatePicker(
    BuildContext context,
    DateTime initialDate,
    DateTime minDate,
    DateTime maxDate,
    Function(DateTime) onDateSelected, {
    CupertinoDatePickerMode mode = CupertinoDatePickerMode.date,
  }) async {
    DateTime tempDate = initialDate;

    await showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext context) {
        return Container(
          height: 300,
          padding: const EdgeInsets.only(top: 6),
          margin: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          color: CupertinoColors.systemBackground.resolveFrom(context),
          child: SafeArea(
            top: false,
            child: Column(
              children: [
                // Done button row
                Container(
                  color: CupertinoColors.systemBackground.resolveFrom(context),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CupertinoButton(
                        child: const Text(
                          'Cancel',
                          style: TextStyle(color: AppColors.turkishOrange),
                        ),
                        onPressed: () => Navigator.pop(context),
                      ),
                      CupertinoButton(
                        child: const Text(
                          'Done',
                          style: TextStyle(color: AppColors.turkishOrange),
                        ),
                        onPressed: () {
                          onDateSelected(tempDate);
                          Navigator.pop(context);
                        },
                      ),
                    ],
                  ),
                ),
                // The date picker
                Expanded(
                  child: CupertinoDatePicker(
                    mode: mode,
                    initialDateTime: tempDate,
                    minimumDate: minDate,
                    maximumDate: maxDate,
                    onDateTimeChanged: (DateTime newDate) {
                      tempDate = newDate;
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static Future<void> _showMaterialDatePicker(
    BuildContext context,
    DateTime initialDate,
    DateTime minDate,
    DateTime maxDate,
    Function(DateTime) onDateSelected,
  ) async {
    final DateTime start = initialDate;

    final DateTime? picked = await showGeneralDialog<DateTime>(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Date Picker',
      barrierColor: Colors.black54,
      transitionDuration: const Duration(milliseconds: 300),
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        return SlideTransition(
          position: Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
              .animate(
                CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
              ),
          child: FadeTransition(opacity: animation, child: child),
        );
      },
      pageBuilder: (context, animation, secondaryAnimation) {
        return Center(
          child: DatePickerDialog(
            initialDate: start,
            firstDate: minDate,
            lastDate: maxDate,
          ),
        );
      },
    );

    if (picked != null) {
      onDateSelected(picked);
    }
  }

  static Future<void> _showMaterialDateTimePicker(
    BuildContext context,
    DateTime initialDate,
    DateTime minDate,
    DateTime maxDate,
    Function(DateTime) onDateTimeSelected,
  ) async {
    // 1. Pick Date
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: minDate,
      lastDate: maxDate,
    );

    if (pickedDate == null) return;

    if (!context.mounted) return;

    // 2. Pick Time
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(initialDate),
    );

    if (pickedTime == null) return;

    // Combine
    final DateTime finalDateTime = DateTime(
      pickedDate.year,
      pickedDate.month,
      pickedDate.day,
      pickedTime.hour,
      pickedTime.minute,
    );

    onDateTimeSelected(finalDateTime);
  }
}
