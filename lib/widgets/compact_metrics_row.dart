import 'package:flutter/material.dart';

import '../providers/expense_provider.dart';
import '../theme/app_theme.dart';

class CompactMetricsRow extends StatelessWidget {
  const CompactMetricsRow({
    super.key,
    required this.provider,
  });

  final ExpenseProvider provider;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppGradients.accent,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: AppColors.skyBlue.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.white.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.analytics_rounded,
                  color: AppColors.navy,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'Spending Overview',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.navy.withValues(alpha: 0.8),
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              // Weekly Spend
              Expanded(
                child: _MetricItem(
                  title: 'Weekly',
                  value: provider.totalWeeklySpending.asCurrency(),
                  icon: Icons.calendar_view_week_rounded,
                ),
              ),
              const SizedBox(width: 16),
              // Monthly Spend
              Expanded(
                child: _MetricItem(
                  title: 'Monthly',
                  value: provider.totalMonthlySpending.asCurrency(),
                  icon: Icons.calendar_month_rounded,
                ),
              ),
              const SizedBox(width: 16),
              // Average Ticket
              Expanded(
                child: _MetricItem(
                  title: 'Avg. Ticket',
                  value: provider.averageTicket.asCurrency(),
                  icon: Icons.payments_rounded,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetricItem extends StatelessWidget {
  const _MetricItem({
    required this.title,
    required this.value,
    required this.icon,
  });

  final String title;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              icon,
              size: 16,
              color: AppColors.navy.withValues(alpha: 0.7),
            ),
            const SizedBox(width: 4),
            Text(
              title,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.navy.withValues(alpha: 0.7),
                  ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppColors.navy,
                fontWeight: FontWeight.w700,
              ),
        ),
      ],
    );
  }
}
