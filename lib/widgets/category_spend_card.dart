import 'package:flutter/material.dart';

import '../models/expense.dart';
import '../theme/app_theme.dart';

class CategorySpendCard extends StatelessWidget {
  const CategorySpendCard({
    super.key,
    required this.category,
    required this.amount,
    required this.percent,
  });

  final ExpenseCategory category;
  final double amount;
  final double percent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            category.color.withValues(alpha: 0.15),
            AppColors.white,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.skyBlue.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: category.color.withValues(alpha: 0.2),
            child: Icon(
              category.icon,
              color: AppColors.navy,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            category.label,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.navy,
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 6),
          Text(
            '\$${amount.toStringAsFixed(2)}',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.teal,
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: LinearProgressIndicator(
              value: percent,
              minHeight: 8,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.teal),
              backgroundColor: AppColors.skyBlue.withValues(alpha: 0.5),
            ),
          ),
        ],
      ),
    );
  }
}

