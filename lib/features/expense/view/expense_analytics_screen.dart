import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../shared/widgets/app_card.dart';
import '../models/expense_item.dart';
import '../models/expense_store.dart';

class ExpenseAnalyticsScreen extends StatelessWidget {
  const ExpenseAnalyticsScreen({super.key});

  double _sum(List<ExpenseItem> list, bool income) {
    return list
        .where((e) => e.isIncome == income)
        .fold(0.0, (p, e) => p + e.amount);
  }

  Map<String, double> _byCategory(List<ExpenseItem> list) {
    final m = <String, double>{};
    for (final e in list.where((x) => !x.isIncome)) {
      m[e.category] = (m[e.category] ?? 0) + e.amount;
    }
    return m;
  }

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
      default:
        return AppColors.accent;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<ExpenseItem>>(
      valueListenable: ExpenseStore.items,
      builder: (context, items, _) {
        final income = _sum(items, true);
        final expense = _sum(items, false);
        final map = _byCategory(items);

        final entries = map.entries.toList()
          ..sort((a, b) => b.value.compareTo(a.value));

        final total = expense == 0 ? 1.0 : expense;

        final sections = entries.take(6).map((e) {
          final v = (e.value / total) * 100;
          return PieChartSectionData(
            value: e.value,
            title: "${v.toStringAsFixed(0)}%",
            radius: 60,
            titleStyle: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontSize: 12,
            ),
            color: _catColor(e.key),
          );
        }).toList();

        final spots = _weeklySpots(items);

        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Expense breakdown",
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    height: 180,
                    child: PieChart(
                      PieChartData(
                        sectionsSpace: 2,
                        centerSpaceRadius: 32,
                        sections: sections.isEmpty
                            ? [
                                PieChartSectionData(
                                  value: 1,
                                  title: "—",
                                  color: Colors.white24,
                                  radius: 60,
                                  titleStyle: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ]
                            : sections,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  for (final e in entries.take(6))
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: _LegendRow(
                        color: _catColor(e.key),
                        title: e.key,
                        value: "\$${e.value.toStringAsFixed(2)}",
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            AppCard(
              child: SizedBox(
                height: 220,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Weekly spend trend",
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Expanded(
                      child: LineChart(
                        LineChartData(
                          borderData: FlBorderData(show: false),
                          titlesData: FlTitlesData(show: false),
                          gridData: FlGridData(show: false),
                          lineTouchData: LineTouchData(enabled: false),
                          minX: 0,
                          maxX: 6,
                          lineBarsData: [
                            LineChartBarData(
                              isCurved: true,
                              barWidth: 3,
                              color: AppColors.red,
                              dotData: FlDotData(show: false),
                              belowBarData: BarAreaData(
                                show: true,
                                color: AppColors.red.withOpacity(0.12),
                              ),
                              spots: spots,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        _MiniStat(
                          label: "Income",
                          value: "\$${income.toStringAsFixed(0)}",
                          color: AppColors.green,
                        ),
                        const SizedBox(width: 12),
                        _MiniStat(
                          label: "Expense",
                          value: "\$${expense.toStringAsFixed(0)}",
                          color: AppColors.red,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  List<FlSpot> _weeklySpots(List<ExpenseItem> items) {
    final now = DateTime.now();
    final days = List.generate(7, (_) => 0.0);

    for (final e in items.where((x) => !x.isIncome)) {
      final diff = now
          .difference(DateTime(e.date.year, e.date.month, e.date.day))
          .inDays;
      if (diff >= 0 && diff <= 6) {
        days[6 - diff] += e.amount; // oldest -> newest
      }
    }

    return List.generate(7, (i) => FlSpot(i.toDouble(), days[i]));
  }
}

class _LegendRow extends StatelessWidget {
  final Color color;
  final String title;
  final String value;

  const _LegendRow({
    required this.color,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _MiniStat({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.10),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.22)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w700,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              value,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
