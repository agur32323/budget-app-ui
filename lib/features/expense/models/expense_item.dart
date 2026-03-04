class ExpenseItem {
  final String id;
  final bool isIncome; // false: expense, true: income
  final double amount;
  final String category;
  final String note;
  final DateTime date;

  const ExpenseItem({
    required this.id,
    required this.isIncome,
    required this.amount,
    required this.category,
    required this.note,
    required this.date,
  });
}
