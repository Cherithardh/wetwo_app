import 'package:flutter/material.dart';
import 'package:wetwo_app/Design%20System/colors.dart';

/// Shows a bottom sheet with selectable options
///
/// Usage:
/// ```dart
/// GestureDetector(
///   onTap: () => showOptionSelector(
///     context: context,
///     options: ["Monthly", "Weekly", "Paycheck"],
///     onSelect: (val) => setState(() => _selectedValue = val),
///   ),
///   child: YourCustomWidget(),
/// )
/// ```
void showOptionSelector({
  required BuildContext context,
  required List<String> options,
  required Function(String) onSelect,
}) {
  showModalBottomSheet(
    context: context,
    backgroundColor: AppColors.darkGrey,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) => Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: options
            .map(
              (option) => ListTile(
                title: Text(
                  option,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.cloudWhite,
                    fontFamily: "Geist",
                    fontSize: 16,
                  ),
                ),
                onTap: () {
                  onSelect(option);
                  Navigator.pop(context);
                },
              ),
            )
            .toList(),
      ),
    ),
  );
}
