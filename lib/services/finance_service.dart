import '../main.dart'; // To access the 'supabase' client variable

class FinanceService {
  // 1. Fetch Monthly Income (Total Balance)
  Future<double> getMonthlyIncome() async {
    final userId = supabase.auth.currentUser!.id;
    final data = await supabase
        .from('profiles')
        .select('monthly_income')
        .eq('id', userId)
        .single();

    return (data['monthly_income'] as num).toDouble();
  }

  // 2. Fetch Bills
  Future<List<Map<String, dynamic>>> getBills() async {
    final userId = supabase.auth.currentUser!.id;
    final response = await supabase
        .from('bills')
        .select()
        .eq('user_id', userId)
        .order('due_day', ascending: true);

    return List<Map<String, dynamic>>.from(response);
  }

  // 3. Add a New Bill
  Future<void> addBill(
    String name,
    double amount,
    int dueDay,
    String iconName,
  ) async {
    final userId = supabase.auth.currentUser!.id;
    await supabase.from('bills').insert({
      'user_id': userId,
      'name': name,
      'amount': amount,
      'due_day': dueDay,
      'icon': iconName,
    });
  }

  // 4. Fetch Recent Transactions
  Future<List<Map<String, dynamic>>> getTransactions() async {
    final userId = supabase.auth.currentUser!.id;
    final response = await supabase
        .from('transactions')
        .select()
        .eq('user_id', userId)
        .order('date', ascending: false)
        .limit(10); // Get last 10

    return List<Map<String, dynamic>>.from(response);
  }
}
