import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'add_expense_screen.dart';
import 'analytics_screen.dart';
import 'expenses_screen.dart';
import 'home_screen.dart';
import 'profile_screen.dart';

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
    AnalyticsScreen(),
    AddExpenseScreen(),
    ExpensesListScreen(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index.clamp(0, _screens.length - 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    final safeIndex = _selectedIndex.clamp(0, _screens.length - 1);
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      extendBody: true,
      body: PageStorage(
        bucket: _bucket,
        child: _screens[safeIndex],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
          child: Container(
            height: 72,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: AppColors.darkCard.withValues(alpha: 0.90),
              borderRadius: BorderRadius.circular(40),
              border: Border.all(
                color: AppColors.glassBorder,
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.45),
                  blurRadius: 28,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                // 1. Home Icon
                _NavIconButton(
                  icon: Icons.home_rounded,
                  isSelected: safeIndex == 0,
                  onTap: () => _onItemTapped(0),
                ),
                // 2. Charts / Analytics Icon
                _NavIconButton(
                  icon: Icons.pie_chart_rounded,
                  isSelected: safeIndex == 1,
                  onTap: () => _onItemTapped(1),
                ),
                // 3. Center Neon Lime Action Button (+)
                GestureDetector(
                  onTap: () => _onItemTapped(2),
                  child: Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: AppColors.neonLime,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.neonLime.withValues(alpha: 0.45),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.add_rounded,
                      color: Colors.black,
                      size: 30,
                    ),
                  ),
                ),
                // 4. Expenses / Wallet Icon
                _NavIconButton(
                  icon: Icons.account_balance_wallet_rounded,
                  isSelected: safeIndex == 3,
                  onTap: () => _onItemTapped(3),
                ),
                // 5. Profile / Settings Icon
                _NavIconButton(
                  icon: Icons.person_rounded,
                  isSelected: safeIndex == 4,
                  onTap: () => _onItemTapped(4),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavIconButton extends StatelessWidget {
  const _NavIconButton({
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.all(10),
        child: Icon(
          icon,
          color: isSelected ? AppColors.neonLime : AppColors.textMuted,
          size: 24,
        ),
      ),
    );
  }
}


