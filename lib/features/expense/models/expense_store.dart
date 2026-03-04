import 'package:flutter/foundation.dart';
import 'expense_item.dart';
import 'fake_expense_data.dart';

class ExpenseStore {
  static final ValueNotifier<List<ExpenseItem>> items =
      ValueNotifier<List<ExpenseItem>>(FakeExpenseData.seed());

  static void add(ExpenseItem item) {
    final list = [...items.value];
    list.insert(0, item);
    items.value = list;
  }
}
