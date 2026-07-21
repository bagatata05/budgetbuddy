import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/expense.dart';
import '../providers/expense_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/expense_list_item.dart';
import '../widgets/glass_card.dart';

class ExpensesListScreen extends StatefulWidget {
  const ExpensesListScreen({super.key});

  @override
  State<ExpensesListScreen> createState() => _ExpensesListScreenState();
}

class _ExpensesListScreenState extends State<ExpensesListScreen> {
  ExpenseCategory? _categoryFilter;
  _SortMode _sortMode = _SortMode.newest;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ExpenseProvider>();
    final filteredExpenses = _filtered(provider.expenses);
    final total = filteredExpenses.fold<double>(
      0,
      (sum, expense) => sum + expense.amount,
    );
    final average =
        filteredExpenses.isEmpty ? 0.0 : total / filteredExpenses.length;
    final topCategory = _topCategory(filteredExpenses);

    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      appBar: AppBar(
        title: const Text('All Expenses'),
      ),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _SummaryHero(
                  total: total,
                  count: filteredExpenses.length,
                  average: average,
                  topCategory: topCategory?.key,
                  topAmount: topCategory?.value ?? 0.0,
                ),
                const SizedBox(height: 16),
                GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Filter by Category',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          ChoiceChip(
                            label: const Text('All'),
                            selected: _categoryFilter == null,
                            selectedColor: AppColors.neonLime,
                            labelStyle: TextStyle(
                              color: _categoryFilter == null
                                  ? Colors.black
                                  : AppColors.textPrimary,
                              fontWeight: FontWeight.w700,
                            ),
                            onSelected: (_) {
                              setState(() => _categoryFilter = null);
                            },
                          ),
                          ...ExpenseCategory.values.map(
                            (category) => ChoiceChip(
                              label: Text(category.label),
                              selected: _categoryFilter == category,
                              selectedColor: AppColors.neonLime,
                              labelStyle: TextStyle(
                                color: _categoryFilter == category
                                    ? Colors.black
                                    : AppColors.textPrimary,
                                fontWeight: FontWeight.w700,
                              ),
                              onSelected: (selected) {
                                setState(() {
                                  _categoryFilter = selected ? category : null;
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: SegmentedButton<_SortMode>(
                              segments: const [
                                ButtonSegment(
                                  value: _SortMode.newest,
                                  icon: Icon(Icons.schedule_rounded, size: 18),
                                  label: Text('Newest'),
                                ),
                                ButtonSegment(
                                  value: _SortMode.amount,
                                  icon: Icon(Icons.attach_money_rounded, size: 18),
                                  label: Text('Amount'),
                                ),
                              ],
                              selected: {_sortMode},
                              onSelectionChanged: (selection) {
                                setState(() {
                                  _sortMode = selection.first;
                                });
                              },
                              style: ButtonStyle(
                                backgroundColor:
                                    WidgetStateProperty.resolveWith((states) {
                                  final active =
                                      states.contains(WidgetState.selected);
                                  return active
                                      ? AppColors.neonLime
                                      : AppColors.darkCard;
                                }),
                                foregroundColor:
                                    WidgetStateProperty.resolveWith((states) {
                                  final active =
                                      states.contains(WidgetState.selected);
                                  return active
                                      ? Colors.black
                                      : AppColors.textPrimary;
                                }),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
              ]),
            ),
          ),
          if (filteredExpenses.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: const Padding(
                padding: EdgeInsets.only(bottom: 100),
                child: _EmptyState(),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
              sliver: _ExpensesListSliver(expenses: filteredExpenses),
            ),
        ],
      ),
    );
  }

  List<Expense> _filtered(List<Expense> source) {
    var list = source;
    if (_categoryFilter != null) {
      list =
          list.where((expense) => expense.category == _categoryFilter).toList();
    }
    if (_sortMode == _SortMode.amount) {
      list = [...list]..sort((a, b) => b.amount.compareTo(a.amount));
    }
    return list;
  }

  MapEntry<ExpenseCategory, double>? _topCategory(List<Expense> expenses) {
    final totals = <ExpenseCategory, double>{};
    for (final category in ExpenseCategory.values) {
      totals[category] = 0;
    }
    for (final expense in expenses) {
      totals[expense.category] = totals[expense.category]! + expense.amount;
    }
    final significant =
        totals.entries.where((entry) => entry.value > 0).toList();
    if (significant.isEmpty) return null;
    significant.sort((a, b) => b.value.compareTo(a.value));
    return significant.first;
  }
}

class _ExpensesListSliver extends StatelessWidget {
  const _ExpensesListSliver({required this.expenses});

  final List<Expense> expenses;

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          final expense = expenses[index];
          return Padding(
            padding: EdgeInsets.only(
              bottom: index == expenses.length - 1 ? 12 : 16,
            ),
            child: _DismissibleExpense(
              expense: expense,
              child: ExpenseListItem(
                expense: expense,
                dense: true,
              ),
            ),
          );
        },
        childCount: expenses.length,
      ),
    );
  }
}

class _DismissibleExpense extends StatelessWidget {
  const _DismissibleExpense({
    required this.expense,
    required this.child,
  });

  final Expense expense;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(expense.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: Colors.redAccent,
          borderRadius: BorderRadius.circular(22),
        ),
        child: const Icon(
          Icons.delete_outline,
          color: Colors.white,
        ),
      ),
      onDismissed: (_) async {
        await context.read<ExpenseProvider>().removeExpense(expense.id);
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Expense removed')),
          );
        }
      },
      child: child,
    );
  }
}

class _SummaryHero extends StatelessWidget {
  const _SummaryHero({
    required this.total,
    required this.count,
    required this.average,
    required this.topCategory,
    required this.topAmount,
  });

  final double total;
  final int count;
  final double average;
  final ExpenseCategory? topCategory;
  final double topAmount;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: AppGradients.liquidCard,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF92F0EC).withValues(alpha: 0.3),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Spending snapshot',
                  style: TextStyle(
                    color: Colors.black.withValues(alpha: 0.7),
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  total.asCurrency(),
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -1,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '$count items • Avg ${average.asCurrency()}',
                  style: TextStyle(
                    color: Colors.black.withValues(alpha: 0.7),
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Top category',
                  style: TextStyle(
                    color: Colors.black.withValues(alpha: 0.7),
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  topCategory?.label ?? 'N/A',
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  topCategory == null ? '--' : topAmount.asCurrency(),
                  style: TextStyle(
                    color: Colors.black.withValues(alpha: 0.7),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: AppColors.darkCard,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.glassBorder),
          ),
          child: const Icon(
            Icons.inbox_rounded,
            size: 44,
            color: AppColors.neonLime,
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'No expenses found',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Log a purchase using the + button.',
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.textMuted),
        ),
      ],
    );
  }
}

enum _SortMode { newest, amount }


