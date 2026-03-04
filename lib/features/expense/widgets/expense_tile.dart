import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../models/expense_item.dart';

class ExpenseTile extends StatelessWidget {
  final ExpenseItem item;

  const ExpenseTile({super.key, required this.item});

  Color get _color => item.isIncome ? AppColors.green : AppColors.red;

  IconData get _icon {
    if (item.isIncome) return Icons.south_west_rounded;
    switch (item.category) {
      case "Food":
        return Icons.restaurant_rounded;
      case "Transport":
        return Icons.directions_car_rounded;
      case "Shopping":
        return Icons.shopping_bag_rounded;
      case "Bills":
        return Icons.receipt_long_rounded;
      case "Health":
        return Icons.favorite_rounded;
      case "Coffee":
        return Icons.local_cafe_rounded;
      default:
        return Icons.category_rounded;
    }
  }

  String _money(double v) {
    return v.toStringAsFixed(2);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: _color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: _color.withOpacity(0.25)),
            ),
            child: Icon(_icon, color: _color, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.category,
                  style: TextStyle(
                    color: cs.primary,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  item.note.isEmpty ? "—" : item.note,
                  style: TextStyle(
                    color: cs.secondary,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Text(
            "${item.isIncome ? "+" : "-"}\$${_money(item.amount)}",
            style: TextStyle(
              color: _color,
              fontSize: 14.5,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}
