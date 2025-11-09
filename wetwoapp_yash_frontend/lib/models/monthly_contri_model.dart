class MonthContributionData {
  final String month;
  final int amount;
  MonthContributionData({
    required this.month,
    required this.amount,
  });
}

class MonthlyContributionModel {
  final int totalContribution; 
  final List<MonthContributionData> monthData; 

  MonthlyContributionModel({
    required this.totalContribution,
    required this.monthData,
  });
}