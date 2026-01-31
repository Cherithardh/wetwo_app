/// Formats a number with comma separators (e.g., 12456 → "12,456")
String formatMoney(double amount) {
  final number = amount.round();
  final str = number.toString();
  final RegExp regex = RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))');
  return str.replaceAllMapped(regex, (m) => '${m[1]},');
}

/// Formats amount in short form (e.g., 20000 → "20k", 1500000 → "15L")
String formatAmountShort(double amount) {
  if (amount >= 100000) {
    return '${(amount / 100000).round()}L';
  } else if (amount >= 1000) {
    return '${(amount / 1000).round()}k';
  }
  return amount.round().toString();
}
