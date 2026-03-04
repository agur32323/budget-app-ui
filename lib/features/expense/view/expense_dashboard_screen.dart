import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/app_card.dart';
import '../models/expense_item.dart';
import '../models/expense_store.dart';
import '../widgets/category_chip.dart';
import '../widgets/expense_tile.dart';
import '../widgets/summary_cards.dart';
import 'add_expense_screen.dart';
import 'expense_analytics_screen.dart';

class ExpenseDashboardScreen extends StatefulWidget {
  const ExpenseDashboardScreen({super.key});

  @override
  State<ExpenseDashboardScreen> createState() => _ExpenseDashboardScreenState();
}

class _ExpenseDashboardScreenState extends State<ExpenseDashboardScreen> {
  int tab = 0; // 0: dashboard, 1: add, 2: analytics
  String selectedCategory = "All";

  Color _catColor(String c) {
    switch (c) {
      case "Food":
        return AppColors.amber;
      case "Transport":
        return AppColors.blue;
      case "Shopping":
        return AppColors.accent;
      case "Bills":
        return AppColors.red;
      case "Health":
        return AppColors.green;
      case "Coffee":
        return AppColors.amber;
      case "Salary":
      case "Freelance":
        return AppColors.green;
      default:
        return AppColors.accent;
    }
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _DashboardBody(
        selectedCategory: selectedCategory,
        onSelectCategory: (c) => setState(() => selectedCategory = c),
        catColor: _catColor,
      ),
      const AddExpenseScreen(),
      const ExpenseAnalyticsScreen(),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          tab == 0
              ? "Budget"
              : tab == 1
              ? "Add"
              : "Analytics",
          style: const TextStyle(fontWeight: FontWeight.w900),
        ),
        foregroundColor: AppColors.textPrimary,
      ),
      body: SafeArea(child: pages[tab]),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.card,
          border: Border(top: BorderSide(color: AppColors.border)),
        ),
        child: BottomNavigationBar(
          currentIndex: tab,
          onTap: (i) => setState(() => tab = i),
          backgroundColor: Colors.transparent,
          elevation: 0,
          selectedItemColor: AppColors.textPrimary,
          unselectedItemColor: AppColors.textSecondary,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.dashboard_rounded),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.add_circle_outline_rounded),
              label: "Add",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.insights_rounded),
              label: "Charts",
            ),
          ],
        ),
      ),
      floatingActionButton: tab == 0
          ? FloatingActionButton(
              backgroundColor: AppColors.accent,
              foregroundColor: Colors.white,
              onPressed: () => setState(() => tab = 1),
              child: const Icon(Icons.add_rounded),
            )
          : null,
    );
  }
}

class _DashboardBody extends StatelessWidget {
  final String selectedCategory;
  final ValueChanged<String> onSelectCategory;
  final Color Function(String) catColor;

  const _DashboardBody({
    required this.selectedCategory,
    required this.onSelectCategory,
    required this.catColor,
  });

  double _sum(List<ExpenseItem> list, bool income) {
    return list
        .where((e) => e.isIncome == income)
        .fold(0.0, (p, e) => p + e.amount);
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<ExpenseItem>>(
      valueListenable: ExpenseStore.items,
      builder: (context, items, _) {
        final income = _sum(items, true);
        final expense = _sum(items, false);
        final balance = income - expense;

        final cats = <String>{"All", ...items.map((e) => e.category)}.toList();

        final filtered = selectedCategory == "All"
            ? items
            : items.where((e) => e.category == selectedCategory).toList();

        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            SummaryCards(income: income, expense: expense, balance: balance),
            const SizedBox(height: 16),

            AppCard(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Categories",
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (final c in cats) ...[
                          CategoryChip(
                            text: c,
                            color: catColor(c),
                            selected: selectedCategory == c,
                            onTap: () => onSelectCategory(c),
                          ),
                          const SizedBox(width: 10),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Recent transactions",
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 8),
                  for (final e in filtered.take(8)) ...[
                    ExpenseTile(item: e),
                    Divider(
                      height: 16,
                      thickness: 1,
                      color: Colors.white.withOpacity(0.06),
                    ),
                  ],
                  if (filtered.isEmpty)
                    const Padding(
                      padding: EdgeInsets.only(top: 8),
                      child: Text(
                        "No items for this category.",
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                    ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
