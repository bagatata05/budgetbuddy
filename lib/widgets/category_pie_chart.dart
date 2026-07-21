import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

import '../models/expense.dart';
import '../theme/app_theme.dart';

class CategoryPieChart extends StatelessWidget {
  const CategoryPieChart({
    super.key,
    required this.categoryTotals,
    this.width = 280,
    this.height = 280,
  });

  final Map<ExpenseCategory, double> categoryTotals;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    final totalSpend = categoryTotals.values.fold<double>(0, (sum, value) => sum + value);
    
    if (totalSpend == 0) {
      return SizedBox(
        width: width,
        height: height,
        child: const Center(
          child: Text(
            'No spending data yet',
            style: TextStyle(
              color: AppColors.textMuted,
              fontSize: 15,
            ),
          ),
        ),
      );
    }

    final chartData = categoryTotals.entries
        .where((entry) => entry.value > 0)
        .map((entry) => _ChartData(
              category: entry.key,
              amount: entry.value,
              percent: (entry.value / totalSpend) * 100,
            ))
        .toList();

    // Sort by amount descending
    chartData.sort((a, b) => b.amount.compareTo(a.amount));

    return SizedBox(
      width: width,
      height: height,
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Adjust layout based on available width
          if (constraints.maxWidth < 300) {
            // Narrow screens: stack chart and legend vertically
            return Column(
              children: [
                SizedBox(
                  height: height * 0.7,
                  child: PieChart(
                    PieChartData(
                      sectionsSpace: 3,
                      centerSpaceRadius: 46,
                      sections: chartData.map((data) {
                        final color = data.category.color;
                        
                        return PieChartSectionData(
                          color: color,
                          value: data.amount,
                          title: '${data.percent.toStringAsFixed(0)}%',
                          radius: 42,
                          titleStyle: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w900,
                            color: Colors.black,
                          ),
                          titlePositionPercentageOffset: 0.55,
                        );
                      }).toList(),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: height * 0.3,
                  child: _buildCompactLegend(chartData),
                ),
              ],
            );
          }
          
          // Normal layout: side by side
          return Row(
            children: [
              // Pie Chart
              Expanded(
                flex: 3,
                child: PieChart(
                  PieChartData(
                    sectionsSpace: 3,
                    centerSpaceRadius: 54,
                    sections: chartData.map((data) {
                      final color = data.category.color;
                      
                      return PieChartSectionData(
                        color: color,
                        value: data.amount,
                        title: '${data.percent.toStringAsFixed(0)}%',
                        radius: 48,
                        titleStyle: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w900,
                          color: Colors.black,
                        ),
                        titlePositionPercentageOffset: 0.55,
                      );
                    }).toList(),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              // Legend
              Expanded(
                flex: 2,
                child: _buildLegend(chartData),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildLegend(List<_ChartData> chartData) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: chartData.map((data) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: data.category.color,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      data.category.label,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    Text(
                      '\$${data.amount.toStringAsFixed(0)}',
                      style: TextStyle(
                        fontSize: 11,
                        color: data.category.color,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildCompactLegend(List<_ChartData> chartData) {
    return Wrap(
      spacing: 10,
      runSpacing: 6,
      children: chartData.map((data) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: data.category.color,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 4),
            Text(
              data.category.label,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        );
      }).toList(),
    );
  }
}

class _ChartData {
  const _ChartData({
    required this.category,
    required this.amount,
    required this.percent,
  });

  final ExpenseCategory category;
  final double amount;
  final double percent;
}

