import 'package:wetwoapp_yash_frontend/models/monthly_contri_model.dart';
import '../models/goals_model.dart';

final MonthlyContributionModel mockContributionData = MonthlyContributionModel(
  totalContribution: 35650,
  monthData: [
    MonthContributionData(month: "Jan", amount: 15000),
    MonthContributionData(month: "Feb", amount: 20000),
    MonthContributionData(month: "Mar", amount: 15000),
    MonthContributionData(month: "Apr", amount: 50000),
    MonthContributionData(month: "May", amount: 35000),
    MonthContributionData(month: "Jun", amount: 35000),
  ],
);

final List<GoalsModel> mockGoalsData = [
  GoalsModel(
    title: "Vacation",
    date: DateTime(2025, 11, 23),
    targetAmount: 300000,
    savedAmount: 166000,
    iconData: 'assets/cheers.svg',
    participants: [
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQOALqcMjby_cOSIr-3GFWRO_zY_j0qcB4zRA&s',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQOALqcMjby_cOSIr-3GFWRO_zY_j0qcB4zRA&s',
    ],
  ),
  GoalsModel(
    title: "Emergency Fund",
    date: DateTime(2025, 10, 30),
    targetAmount: 180000,
    savedAmount: 118800,
    iconData: 'assets/bank.svg',
    participants: [],
  ),
  GoalsModel(
    title: "Home",
    date: DateTime(2027, 8, 23),
    targetAmount: 30000000,
    savedAmount: 24000000,
    iconData: 'assets/home.svg', 
    participants: [
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQOALqcMjby_cOSIr-3GFWRO_zY_j0qcB4zRA&s',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQOALqcMjby_cOSIr-3GFWRO_zY_j0qcB4zRA&s',
    ],
  ),
];