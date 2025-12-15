import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/expense_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/category_pie_chart.dart';
import '../widgets/expense_list_item.dart';
import '../widgets/glass_card.dart';
import '../widgets/compact_metrics_row.dart';
import '../widgets/monthly_trend_chart.dart';
import '../widgets/section_header.dart';
import '../widgets/weekly_bar_chart.dart';
import 'add_expense_screen.dart';
import 'analytics_screen.dart';
import 'expenses_screen.dart';

class HomeDashboardScreen extends StatelessWidget {
  const HomeDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final expenseProvider = context.watch<ExpenseProvider>();
    final categoryTotals = expenseProvider.spendingByCategory;
    final recents = expenseProvider.recentExpenses;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
          child: Column(
            children: [
              _HeroHeader(provider: expenseProvider),
              const SizedBox(height: 24),
              CompactMetricsRow(provider: expenseProvider),
              const SizedBox(height: 24),
              GlassCard(
                child: Column(
                  children: [
                    SectionHeader(
                      title: 'Weekly rhythm',
                      subtitle: 'Visualize the last 7 days',
                      actionLabel: 'Add expense',
                      onActionTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const AddExpenseScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      height: 220,
                      child: WeeklyBarChart(data: expenseProvider.lastSevenDays),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SectionHeader(
                      title: 'Categories',
                      subtitle: 'Track where your money flows',
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      height: 320,
                      child: CategoryPieChart(
                        categoryTotals: categoryTotals,
                        width: double.infinity,
                        height: 280,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SectionHeader(
                      title: 'Recent activity',
                      subtitle: 'Latest expenses at a glance',
                      actionLabel: 'See all',
                      onActionTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const ExpensesListScreen(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    if (recents.isEmpty)
                      const Text(
                        'No expenses yet. Tap Add to create your first entry.',
                        style: TextStyle(color: AppColors.navy),
                      )
                    else
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: recents.length,
                        separatorBuilder: (context, _) =>
                            const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          return ExpenseListItem(
                            expense: recents[index],
                            dense: true,
                          );
                        },
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SectionHeader(
                      title: 'Trendline',
                      subtitle: 'Expanded month-by-month view',
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 240,
                      child: MonthlyTrendChart(
                        data: expenseProvider.dailyTotals,
                        compact: false,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroHeader extends StatelessWidget {
  const _HeroHeader({
    required this.provider,
  });

  final ExpenseProvider provider;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: AppGradients.hero,
        borderRadius: BorderRadius.circular(32),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Hello there 👋',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.skyBlue,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Stay mindful with BudgetBuddy',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: AppColors.white,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 16),
          Text(
            'Capture expenses in seconds, track weekly and monthly progress, and keep your goals in view.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.white.withValues(alpha: 0.8),
                ),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.white,
                  foregroundColor: AppColors.navy,
                ),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const AddExpenseScreen(),
                    ),
                  );
                },
                icon: const Icon(Icons.flash_on_rounded),
                label: const Text('Log expense'),
              ),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.white),
                  foregroundColor: AppColors.white,
                ),
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const AnalyticsScreen(),
                    ),
                  );
                },
                icon: const Icon(Icons.auto_graph_rounded),
                label: const Text('View analytics'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}


