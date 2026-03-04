import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/expense/view/expense_dashboard_screen.dart';

void main() {
  runApp(const BudgetApp());
}

class BudgetApp extends StatelessWidget {
  const BudgetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark(),
      home: const ExpenseDashboardScreen(),
    );
  }
}
