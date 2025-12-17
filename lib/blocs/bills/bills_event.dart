abstract class BillsEvent {}

class BillsScreenInitial extends BillsEvent {
  final DateTime month;
  BillsScreenInitial({required this.month});
}
