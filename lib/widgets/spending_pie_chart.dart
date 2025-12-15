import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../models/expense.dart';
import '../theme/app_theme.dart';

class SpendingPieChart extends StatelessWidget {
  const SpendingPieChart({
    super.key,
    required this.data,
  });

  final Map<ExpenseCategory, double> data;

  @override
  Widget build(BuildContext context) {
    final filtered = data.entries.where((entry) => entry.value > 0).toList();

    if (filtered.isEmpty) {
      return const Center(
        child: Text(
          'Add expenses to see category insights',
          style: TextStyle(color: AppColors.navy),
        ),
      );
    }

    final total = filtered.fold<double>(0, (sum, item) => sum + item.value);
    
    return LayoutBuilder(
      builder: (context, constraints) {
        final isSmallScreen = constraints.maxWidth < 350;
        final centerRadius = isSmallScreen ? 40.0 : 48.0;
        final radius = isSmallScreen ? 60.0 : 70.0;
        final fontSize = isSmallScreen ? 10.0 : 12.0;
        
        return PieChart(
          PieChartData(
            sectionsSpace: 2,
            centerSpaceRadius: centerRadius,
            sections: filtered
                .map(
                  (entry) => PieChartSectionData(
                    color: entry.key.color,
                    value: entry.value,
                    title: '${((entry.value / total) * 100).toStringAsFixed(0)}%',
                    radius: radius,
                    titleStyle: TextStyle(
                      color: AppColors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: fontSize,
                    ),
                    titlePositionPercentageOffset: 0.6,
                  ),
                )
                .toList(),
          ),
        );
      },
    );
  }
}

