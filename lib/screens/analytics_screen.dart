import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/expense.dart';
import '../providers/expense_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';
import '../widgets/metric_card.dart';
import '../widgets/monthly_trend_chart.dart';
import '../widgets/section_header.dart';
import '../widgets/spending_pie_chart.dart';
import '../widgets/weekly_bar_chart.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ExpenseProvider>();
    final categoryTotals = provider.spendingByCategory;
    final topCategory = _topCategory(categoryTotals);
    final weeklySpend = provider.totalWeeklySpending;
    final monthlySpend = provider.totalMonthlySpending;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Analytics'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
        child: Column(
          children: [
            GlassCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SectionHeader(
                    title: 'Insights',
                    subtitle: 'Automated highlights',
                  ),
                  const SizedBox(height: 16),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final width = constraints.maxWidth;
                      final crossAxisCount = width > 900
                          ? 3
                          : width > 600
                              ? 2
                              : 1;
                      return GridView.count(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        crossAxisCount: crossAxisCount,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        childAspectRatio: 1.6,
                        children: [
                          MetricCard(
                            title: 'Weekly spend',
                            value: weeklySpend.asCurrency(),
                            description: 'Past 7 days',
                            icon: Icons.auto_graph_rounded,
                          ),
                          MetricCard(
                            title: 'Monthly spend',
                            value: monthlySpend.asCurrency(),
                            description: 'Current cycle',
                            icon: Icons.trending_up_rounded,
                          ),
                          MetricCard(
                            title: 'Top category',
                            value: topCategory?.key.label ?? 'N/A',
                            description: topCategory == null
                                ? 'Add expenses to see insights'
                                : topCategory.value.asCurrency(),
                            icon: Icons.workspace_premium_rounded,
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            GlassCard(
              child: Column(
                children: [
                  SectionHeader(
                    title: 'Spending by category',
                    subtitle: 'Visualize distribution',
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 300,
                    child: SpendingPieChart(
                      data: categoryTotals,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Wrap(
                    spacing: 16,
                    runSpacing: 8,
                    children: categoryTotals.entries
                        .where((entry) => entry.value > 0)
                        .map(
                          (entry) => _LegendChip(
                            label: entry.key.label,
                            amount: entry.value.asCurrency(),
                            color: entry.key.color,
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            GlassCard(
              child: Column(
                children: [
                  SectionHeader(
                    title: 'Weekly overview',
                    subtitle: 'Day-by-day performance',
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 220,
                    child: WeeklyBarChart(
                      data: provider.lastSevenDays,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            GlassCard(
              child: Column(
                children: [
                  SectionHeader(
                    title: 'Monthly trend',
                    subtitle: 'Cumulative progress',
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 260,
                    child: MonthlyTrendChart(
                      data: provider.dailyTotals,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  MapEntry<ExpenseCategory, double>? _topCategory(
    Map<ExpenseCategory, double> data,
  ) {
    final filtered =
        data.entries.where((entry) => entry.value > 0).toList();
    if (filtered.isEmpty) return null;
    filtered.sort((a, b) => b.value.compareTo(a.value));
    return filtered.first;
  }
}

class _LegendChip extends StatelessWidget {
  const _LegendChip({
    required this.label,
    required this.amount,
    required this.color,
  });

  final String label;
  final String amount;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(width: 12),
          Text(
            amount,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.teal,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}

