import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'add_expense_screen.dart';
import 'analytics_screen.dart';
import 'expenses_screen.dart';
import 'home_screen.dart';

class ShellScreen extends StatefulWidget {
  const ShellScreen({super.key});

  @override
  State<ShellScreen> createState() => _ShellScreenState();
}

class _ShellScreenState extends State<ShellScreen> {
  int _selectedIndex = 0;
  final PageStorageBucket _bucket = PageStorageBucket();

  final List<Widget> _screens = const [
    HomeDashboardScreen(),
    AddExpenseScreen(),
    ExpensesListScreen(),
    AnalyticsScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageStorage(
        bucket: _bucket,
        child: _screens[_selectedIndex],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: NavigationBar(
            height: 72,
            selectedIndex: _selectedIndex,
            onDestinationSelected: _onItemTapped,
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_rounded, color: AppColors.navy),
                selectedIcon: Icon(Icons.home_rounded, color: AppColors.skyBlue),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(Icons.add_circle_outline_rounded, color: AppColors.navy),
                selectedIcon:
                    Icon(Icons.add_circle_outline_rounded, color: AppColors.skyBlue),
                label: 'Add',
              ),
              NavigationDestination(
                icon: Icon(Icons.list_alt_rounded, color: AppColors.navy),
                selectedIcon: Icon(Icons.list_alt_rounded, color: AppColors.skyBlue),
                label: 'Expenses',
              ),
              NavigationDestination(
                icon: Icon(Icons.show_chart_rounded, color: AppColors.navy),
                selectedIcon:
                    Icon(Icons.show_chart_rounded, color: AppColors.skyBlue),
                label: 'Charts',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

