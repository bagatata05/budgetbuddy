import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

enum ExpenseCategory {
  food,
  transport,
  entertainment,
  health,
  utilities,
  shopping,
}

class Expense {
  Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
  });

  final String id;
  final String title;
  final double amount;
  final ExpenseCategory category;
  final DateTime date;
}

extension ExpenseCategoryX on ExpenseCategory {
  String get label {
    switch (this) {
      case ExpenseCategory.food:
        return 'Food';
      case ExpenseCategory.transport:
        return 'Transport';
      case ExpenseCategory.entertainment:
        return 'Entertainment';
      case ExpenseCategory.health:
        return 'Health';
      case ExpenseCategory.utilities:
        return 'Utilities';
      case ExpenseCategory.shopping:
        return 'Shopping';
    }
  }

  IconData get icon {
    switch (this) {
      case ExpenseCategory.food:
        return Icons.restaurant_rounded;
      case ExpenseCategory.transport:
        return Icons.directions_bus_filled_rounded;
      case ExpenseCategory.entertainment:
        return Icons.videogame_asset_rounded;
      case ExpenseCategory.health:
        return Icons.monitor_heart_rounded;
      case ExpenseCategory.utilities:
        return Icons.flash_on_rounded;
      case ExpenseCategory.shopping:
        return Icons.shopping_bag_rounded;
    }
  }

  Color get color {
    switch (this) {
      case ExpenseCategory.food:
        return AppColors.navy;
      case ExpenseCategory.transport:
        return AppColors.teal;
      case ExpenseCategory.entertainment:
        return AppColors.skyBlue;
      case ExpenseCategory.health:
        return AppColors.beige;
      case ExpenseCategory.utilities:
        return AppColors.navy;
      case ExpenseCategory.shopping:
        return AppColors.teal;
    }
  }
}

