import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/expense.dart';
import '../theme/app_theme.dart';

class ExpenseListItem extends StatelessWidget {
  ExpenseListItem({
    super.key,
    required this.expense,
    this.dense = false,
    this.square = false,
  });

  final Expense expense;
  final bool dense;
  final bool square;
  final DateFormat _dateFormat = DateFormat('MMM dd, yyyy');

  @override
  Widget build(BuildContext context) {
    if (square) {
      return _SquareExpenseCard(
        expense: expense,
        dateFormat: _dateFormat,
      );
    }

    return Container(
      padding: EdgeInsets.all(dense ? 14 : 18),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.skyBlue.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: dense ? 22 : 26,
            backgroundColor: expense.category.color.withValues(alpha: 0.15),
            child: Icon(
              expense.category.icon,
              color: AppColors.navy,
              size: dense ? 20 : null,
            ),
          ),
          SizedBox(width: dense ? 12 : 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  expense.title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        fontSize: dense ? 16 : null,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${expense.category.label} • ${_dateFormat.format(expense.date)}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.navy.withValues(alpha: 0.7),
                      ),
                ),
              ],
            ),
          ),
          SizedBox(width: dense ? 12 : 16),
          Text(
            '\$${expense.amount.toStringAsFixed(2)}',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.teal,
                  fontWeight: FontWeight.bold,
                  fontSize: dense ? 18 : null,
                ),
          ),
        ],
      ),
    );
  }
}

class _SquareExpenseCard extends StatelessWidget {
  const _SquareExpenseCard({
    required this.expense,
    required this.dateFormat,
  });

  final Expense expense;
  final DateFormat dateFormat;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.white,
            AppColors.skyBlue.withValues(alpha: 0.3),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: AppColors.skyBlue.withValues(alpha: 0.4),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: expense.category.color.withValues(alpha: 0.18),
            child: Icon(
              expense.category.icon,
              color: AppColors.navy,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            expense.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            expense.category.label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.navy.withValues(alpha: 0.7),
                ),
          ),
          const Spacer(),
          Text(
            dateFormat.format(expense.date),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.navy.withValues(alpha: 0.6),
                ),
          ),
          const SizedBox(height: 8),
          Text(
            '\$${expense.amount.toStringAsFixed(2)}',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.teal,
                  fontWeight: FontWeight.bold,
                ),
          ),
        ],
      ),
    );
  }
}

