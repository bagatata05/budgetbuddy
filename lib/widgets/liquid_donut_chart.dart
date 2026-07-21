import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../models/expense.dart';
import '../theme/app_theme.dart';

class LiquidDonutChart extends StatelessWidget {
  const LiquidDonutChart({
    super.key,
    required this.categoryTotals,
    this.totalAmountText = '\$581.46',
  });

  final Map<ExpenseCategory, double> categoryTotals;
  final String totalAmountText;

  @override
  Widget build(BuildContext context) {
    final activeEntries = categoryTotals.entries.where((e) => e.value > 0).toList();

    // Mock sample categories if empty to match image preview beautifully
    final displayEntries = activeEntries.isNotEmpty
        ? activeEntries
        : [
            MapEntry(ExpenseCategory.food, 67.0),
            MapEntry(ExpenseCategory.health, 78.0),
            MapEntry(ExpenseCategory.transport, 26.0),
            MapEntry(ExpenseCategory.shopping, 41.0),
            MapEntry(ExpenseCategory.utilities, 120.0),
            MapEntry(ExpenseCategory.entertainment, 90.0),
          ];

    final total = displayEntries.fold<double>(0, (sum, item) => sum + item.value);

    return SizedBox(
      height: 220,
      width: 220,
      child: Stack(
        alignment: Alignment.center,
        children: [
          PieChart(
            PieChartData(
              sectionsSpace: 4,
              centerSpaceRadius: 75,
              startDegreeOffset: 270,
              sections: displayEntries.map((entry) {
                return PieChartSectionData(
                  color: entry.key.color,
                  value: entry.value,
                  showTitle: false,
                  radius: 24,
                );
              }).toList(),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Total expenses',
                style: TextStyle(
                  color: AppColors.textMuted.withValues(alpha: 0.8),
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                activeEntries.isNotEmpty ? '\$${total.toStringAsFixed(2)}' : totalAmountText,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 26,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.5,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
