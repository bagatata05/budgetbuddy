import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/expense.dart';

class StorageService {
  static const String _expensesKey = 'expenses';
  
  static Future<List<Expense>> loadExpenses() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final expensesJson = prefs.getString(_expensesKey);
      
      if (expensesJson == null) return [];
      
      final List<dynamic> expensesList = json.decode(expensesJson);
      return expensesList.map((json) => _expenseFromJson(json)).toList();
    } catch (e) {
      debugPrint('Error loading expenses: $e');
      return [];
    }
  }
  
  static Future<void> saveExpenses(List<Expense> expenses) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final expensesJson = json.encode(expenses.map((e) => _expenseToJson(e)).toList());
      final success = await prefs.setString(_expensesKey, expensesJson);
      if (!success) {
        debugPrint('Failed to save expenses: SharedPreferences.setString returned false');
      }
    } catch (e) {
      debugPrint('Error saving expenses: $e');
      rethrow; // Re-throw to let the provider handle it
    }
  }
  
  static Map<String, dynamic> _expenseToJson(Expense expense) {
    return {
      'id': expense.id,
      'title': expense.title,
      'amount': expense.amount,
      'category': expense.category.name,
      'date': expense.date.toIso8601String(),
    };
  }
  
  static Expense _expenseFromJson(Map<String, dynamic> json) {
    return Expense(
      id: json['id'],
      title: json['title'],
      amount: json['amount'].toDouble(),
      category: ExpenseCategory.values.firstWhere(
        (category) => category.name == json['category'],
      ),
      date: DateTime.parse(json['date']),
    );
  }
}