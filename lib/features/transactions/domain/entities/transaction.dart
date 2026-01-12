class Transaction {
  final int? id;
  final String title;
  final double amount;
  final String type; // 'income' ou 'expense'
  final String category;
  final DateTime date;

  Transaction({
    this.id,
    required this.title,
    required this.amount,
    required this.type,
    required this.category,
    required this.date,
  });

  bool get isIncome => type == 'income';
  bool get isExpense => type == 'expense';
}
