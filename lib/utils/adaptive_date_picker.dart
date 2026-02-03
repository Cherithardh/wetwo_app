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

  static Future<void> _showCupertinoDatePicker(
    BuildContext context,
    DateTime initialDate,
    DateTime minDate,
    DateTime maxDate,
    Function(DateTime) onDateSelected,
  ) async {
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
                    mode: CupertinoDatePickerMode.date,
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
}
