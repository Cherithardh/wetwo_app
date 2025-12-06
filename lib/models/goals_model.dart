class GoalsModel {
  final String title;
  final DateTime date;
  final int targetAmount;
  final String iconData;
  final int savedAmount;
  final List<String> participants;

  const GoalsModel({
    required this.title,
    required this.date,
    required this.targetAmount,
    required this.iconData,
    required this.savedAmount,
    this.participants = const []
  });
}
