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
    this.onTap,
  });

  final Expense expense;
  final bool dense;
  final bool square;
  final VoidCallback? onTap;
  final DateFormat _timeFormat = DateFormat('h:mm a');
  final DateFormat _dateFormat = DateFormat('MMM dd');

  @override
  Widget build(BuildContext context) {
    if (square) {
      return _SquareExpenseCard(
        expense: expense,
        dateFormat: _dateFormat,
      );
    }

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: dense ? 16 : 20,
        vertical: dense ? 14 : 18,
      ),
      decoration: BoxDecoration(
        color: AppColors.darkCard.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: AppColors.glassBorder,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Left: Dark Circular Icon Container
          Container(
            width: dense ? 44 : 50,
            height: dense ? 44 : 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.darkGlass,
              border: Border.all(
                color: AppColors.glassBorder,
                width: 1,
              ),
            ),
            child: Icon(
              expense.category.icon,
              color: AppColors.textPrimary,
              size: dense ? 20 : 24,
            ),
          ),
          const SizedBox(width: 14),
          // Middle: Title + Subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  expense.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${_timeFormat.format(expense.date)} • ${_dateFormat.format(expense.date)}',
                  style: const TextStyle(
                    color: AppColors.textMuted,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          // Middle optional Category Tag Chip (matching the "+10 🟡" tag in reference)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: expense.category.color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: expense.category.color.withValues(alpha: 0.3),
                width: 1,
              ),
            ),
            child: Text(
              expense.category.label,
              style: TextStyle(
                color: expense.category.color,
                fontWeight: FontWeight.w700,
                fontSize: 11,
              ),
            ),
          ),
          const SizedBox(width: 12),
          // Right: Formatted Transaction Amount
          Text(
            '-\$${expense.amount.toStringAsFixed(2)}',
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w800,
              fontSize: 16,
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
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: AppColors.glassBorder,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.darkGlass,
              border: Border.all(color: AppColors.glassBorder),
            ),
            child: Icon(
              expense.category.icon,
              color: AppColors.textPrimary,
              size: 22,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            expense.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w700,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            expense.category.label,
            style: const TextStyle(
              color: AppColors.textMuted,
              fontSize: 13,
            ),
          ),
          const Spacer(),
          Text(
            dateFormat.format(expense.date),
            style: const TextStyle(
              color: AppColors.textMuted,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '-\$${expense.amount.toStringAsFixed(2)}',
            style: const TextStyle(
              color: AppColors.neonLime,
              fontWeight: FontWeight.w800,
              fontSize: 18,
            ),
          ),
        ],
      ),
    );
  }
}


