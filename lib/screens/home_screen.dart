import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/expense_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/category_pie_chart.dart';
import '../widgets/expense_list_item.dart';
import '../widgets/glass_card.dart';
import '../widgets/liquid_balance_card.dart';
import '../widgets/quick_actions_bar.dart';
import '../widgets/section_header.dart';
import '../widgets/top_header_bar.dart';
import '../widgets/weekly_bar_chart.dart';
import 'add_expense_screen.dart';
import 'analytics_screen.dart';
import 'expenses_screen.dart';
import 'profile_screen.dart';

class HomeDashboardScreen extends StatelessWidget {
  const HomeDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ExpenseProvider>();
    final recents = provider.recentExpenses;
    final categoryTotals = provider.spendingByCategory;
    
    // Total monthly spending formatted or reference amount
    final balanceText = provider.totalMonthlySpending > 0
        ? provider.totalMonthlySpending.asCurrency()
        : '\$14,500';

    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Top Bar Header (Profile chip + Sync icon)
              TopHeaderBar(
                userName: 'Emma Smith',
                onProfileTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const ProfileScreen(),
                    ),
                  );
                },
                onRefreshTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Transactions synced')),
                  );
                },
              ),
              const SizedBox(height: 20),

              // 2. Liquid Balance Hero Card (Iridescent Gradient)
              LiquidBalanceCard(
                balance: balanceText,
                cardNumber: '**** 3098',
              ),
              const SizedBox(height: 20),

              // 3. Quick Action Buttons Row (4 Squircles)
              QuickActionsBar(
                onAddTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const AddExpenseScreen(),
                    ),
                  );
                },
                onDepositTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Deposit features loaded')),
                  );
                },
                onTransferTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const AnalyticsScreen(),
                    ),
                  );
                },
                onMoreTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const ExpensesListScreen(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 28),

              // 4. Transactions Section
              SectionHeader(
                title: 'Transactions',
                actionLabel: 'View all',
                onActionTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const ExpensesListScreen(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 16),

              if (recents.isEmpty)
                GlassCard(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.receipt_long_rounded,
                            size: 40,
                            color: AppColors.neonLime.withValues(alpha: 0.8),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'No transactions yet',
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontWeight: FontWeight.w700,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Tap the + button to add your first expense.',
                            style: TextStyle(
                              color: AppColors.textMuted,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              else
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: recents.length,
                  separatorBuilder: (context, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    return ExpenseListItem(
                      expense: recents[index],
                      dense: true,
                    );
                  },
                ),

              const SizedBox(height: 28),

              // 5. Weekly Rhythm Visualizer in Liquid Glass
              GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SectionHeader(
                      title: 'Weekly activity',
                      subtitle: 'Last 7 days overview',
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      height: 180,
                      child: WeeklyBarChart(data: provider.lastSevenDays),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // 6. Category Spending Distribution
              GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SectionHeader(
                      title: 'Expenses breakdown',
                      subtitle: 'Category distribution',
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      height: 260,
                      child: CategoryPieChart(
                        categoryTotals: categoryTotals,
                        width: double.infinity,
                        height: 240,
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



