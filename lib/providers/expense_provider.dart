import 'dart:math';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/expense.dart';
import '../models/daily_spending.dart';
import '../services/storage_service.dart';

class ExpenseProvider extends ChangeNotifier {
  ExpenseProvider() {
    _loadExpenses();
  }

  final List<Expense> _expenses = [];

  Future<void> _loadExpenses() async {
    final expenses = await StorageService.loadExpenses();
    _expenses.clear();
    _expenses.addAll(expenses);
    notifyListeners();
  }

  Future<void> _saveExpenses() async {
    await StorageService.saveExpenses(_expenses);
  }

  List<Expense> get expenses {
    final sorted = [..._expenses]..sort((a, b) => b.date.compareTo(a.date));
    return List.unmodifiable(sorted);
  }

  List<Expense> get recentExpenses => expenses.take(4).toList();

  
  Future<void> addExpense({
    required String title,
    required double amount,
    required ExpenseCategory category,
    required DateTime date,
  }) async {
    final expense = Expense(
      id: _generateId(),
      title: title,
      amount: amount,
      category: category,
      date: date,
    );
    _expenses.add(expense);
    try {
      await _saveExpenses();
      notifyListeners();
    } catch (e) {
      _expenses.removeWhere((exp) => exp.id == expense.id);
      rethrow;
    }
  }

  Future<void> removeExpense(String id) async {
    final expense = _expenses.firstWhere((exp) => exp.id == id);
    _expenses.removeWhere((expense) => expense.id == id);
    try {
      await _saveExpenses();
      notifyListeners();
    } catch (e) {
      _expenses.add(expense);
      rethrow;
    }
  }

  double get totalMonthlySpending {
    final now = DateTime.now();
    final startOfMonth = DateTime(now.year, now.month, 1);
    return _totalBetween(startOfMonth, now);
  }

  double get totalWeeklySpending {
    final today = _startOfDay(DateTime.now());
    final weekStart = today.subtract(const Duration(days: 6));
    return _totalBetween(weekStart, today.add(const Duration(days: 1)));
  }

  double get averageTicket {
    if (_expenses.isEmpty) return 0;
    final total = _expenses.fold<double>(
      0,
      (previousValue, expense) => previousValue + expense.amount,
    );
    return total / _expenses.length;
  }

  Map<ExpenseCategory, double> get spendingByCategory {
    final Map<ExpenseCategory, double> totals = {};
    for (final category in ExpenseCategory.values) {
      totals[category] = 0;
    }
    for (final expense in _expenses) {
      totals[expense.category] = totals[expense.category]! + expense.amount;
    }
    return totals;
  }

  /// Aggregates spending totals per calendar day for chart builders.
  Map<DateTime, double> get dailyTotals {
    final Map<DateTime, double> totals = {};
    for (final expense in _expenses) {
      final key = _startOfDay(expense.date);
      totals[key] = (totals[key] ?? 0) + expense.amount;
    }
    final sortedKeys = totals.keys.toList()..sort();
    return {
      for (final key in sortedKeys) key: totals[key]!,
    };
  }

  List<DailySpending> get lastSevenDays {
    final today = _startOfDay(DateTime.now());
    final start = today.subtract(const Duration(days: 6));
    return List.generate(7, (index) {
      final day = start.add(Duration(days: index));
      final total = _expenses
          .where((expense) => _isSameDay(expense.date, day))
          .fold<double>(0, (sum, expense) => sum + expense.amount);
      return DailySpending(date: day, amount: total);
    });
  }

  double _totalBetween(DateTime start, DateTime end) {
    return _expenses.where((expense) {
      final date = expense.date;
      return !date.isBefore(start) && date.isBefore(end);
    }).fold<double>(0, (sum, expense) => sum + expense.amount);
  }

  DateTime _startOfDay(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  String _generateId() => 'exp_${Random().nextInt(999999)}';
}

extension CurrencyFormatting on num {
  String asCurrency() => NumberFormat.currency(symbol: '\$').format(this);
}

