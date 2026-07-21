import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class QuickActionsBar extends StatelessWidget {
  const QuickActionsBar({
    super.key,
    required this.onAddTap,
    required this.onDepositTap,
    required this.onTransferTap,
    required this.onMoreTap,
  });

  final VoidCallback onAddTap;
  final VoidCallback onDepositTap;
  final VoidCallback onTransferTap;
  final VoidCallback onMoreTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Button 1: Primary Action (White Squircle with Black +)
        Expanded(
          child: _ActionButton(
            isPrimary: true,
            icon: Icons.add_rounded,
            onTap: onAddTap,
          ),
        ),
        const SizedBox(width: 12),
        // Button 2: Deposit / Receive (Dark Glass Squircle)
        Expanded(
          child: _ActionButton(
            icon: Icons.south_rounded,
            onTap: onDepositTap,
          ),
        ),
        const SizedBox(width: 12),
        // Button 3: Send / Transfer (Dark Glass Squircle)
        Expanded(
          child: _ActionButton(
            icon: Icons.north_east_rounded,
            onTap: onTransferTap,
          ),
        ),
        const SizedBox(width: 12),
        // Button 4: Category Grid / More (Dark Glass Squircle)
        Expanded(
          child: _ActionButton(
            icon: Icons.grid_view_rounded,
            onTap: onMoreTap,
          ),
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.onTap,
    this.isPrimary = false,
  });

  final IconData icon;
  final VoidCallback onTap;
  final bool isPrimary;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 64,
        decoration: BoxDecoration(
          color: isPrimary ? Colors.white : AppColors.darkCard,
          borderRadius: BorderRadius.circular(22),
          border: isPrimary
              ? null
              : Border.all(
                  color: AppColors.glassBorder,
                  width: 1,
                ),
          boxShadow: isPrimary
              ? [
                  BoxShadow(
                    color: Colors.white.withValues(alpha: 0.25),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  )
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.25),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  )
                ],
        ),
        child: Center(
          child: Icon(
            icon,
            color: isPrimary ? Colors.black : AppColors.textPrimary,
            size: 26,
          ),
        ),
      ),
    );
  }
}
