import 'package:flutter/material.dart';

class BillInfoModel {
  final String name;
  final double amount;
  final String iconAsset;
  final Color dotColor;

  const BillInfoModel({
    required this.name,
    required this.amount,
    required this.iconAsset,
    required this.dotColor,
  });
}