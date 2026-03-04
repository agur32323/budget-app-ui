import 'dart:math';
import 'expense_item.dart';

class FakeExpenseData {
  static const categories = [
    "Food",
    "Transport",
    "Shopping",
    "Bills",
    "Health",
    "Coffee",
    "Salary",
    "Freelance",
  ];

  static List<ExpenseItem> seed() {
    final now = DateTime.now();
    final r = Random(7);

    final list = <ExpenseItem>[];

    list.addAll([
      ExpenseItem(
        id: "inc1",
        isIncome: true,
        amount: 650.0,
        category: "Salary",
        note: "Monthly salary",
        date: now.subtract(const Duration(days: 2)),
      ),
      ExpenseItem(
        id: "inc2",
        isIncome: true,
        amount: 120.0,
        category: "Freelance",
        note: "UI gig",
        date: now.subtract(const Duration(days: 8)),
      ),
    ]);

    for (int i = 0; i < 16; i++) {
      final day = r.nextInt(14);
      final cat = categories[r.nextInt(6)];
      final amt = (r.nextDouble() * 45) + 6;

      list.add(
        ExpenseItem(
          id: "e$i",
          isIncome: false,
          amount: double.parse(amt.toStringAsFixed(2)),
          category: cat,
          note: cat == "Food" ? "Meal" : "Purchase",
          date: now.subtract(Duration(days: day)),
        ),
      );
    }

    list.sort((a, b) => b.date.compareTo(a.date));
    return list;
  }
}
