import 'package:supabase_flutter/supabase_flutter.dart';

class FinanceRepository {
  final _supabase = Supabase.instance.client;

  // Fetch Bills
  Future<List<Map<String, dynamic>>> fetchBills() async {
    final response = await _supabase
        .from('bills')
        .select()
        .order('due_day', ascending: true);
    return response;
  }

  // Fetch Transactions
  Future<List<Map<String, dynamic>>> fetchRecentTransactions() async {
    final response = await _supabase
        .from('transactions')
        .select()
        .order('date', ascending: false)
        .limit(10);
    return response;
  }

  // Add a Transaction
  Future<void> addTransaction(
    String name,
    double amount,
    String category,
  ) async {
    await _supabase.from('transactions').insert({
      'user_id': _supabase.auth.currentUser!.id,
      'name': name,
      'amount': amount, // Ensure expenses are negative if that's your logic
      'category': category,
      'date': DateTime.now().toIso8601String(),
    });
  }

  // Get Income (Profile)
  Future<double> getMonthlyIncome() async {
    final response = await _supabase
        .from('profiles')
        .select('monthly_income')
        .eq('id', _supabase.auth.currentUser!.id)
        .single();
    return response['monthly_income']?.toDouble() ?? 0.0;
  }
}
