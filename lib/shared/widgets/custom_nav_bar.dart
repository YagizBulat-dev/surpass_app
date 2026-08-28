import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/typography.dart';
import '../../l10n/app_localizations.dart';

class CustomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CustomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final items = [
      _NavItem(icon: Icons.home_outlined, activeIcon: Icons.home, label: AppLocalizations.of(context)!.navHome),
      _NavItem(icon: Icons.fitness_center_outlined, activeIcon: Icons.fitness_center, label: AppLocalizations.of(context)!.navTraining),
      _NavItem(icon: Icons.insights_outlined, activeIcon: Icons.insights, label: AppLocalizations.of(context)!.navInsights),
      _NavItem(icon: Icons.groups_outlined, activeIcon: Icons.groups, label: AppLocalizations.of(context)!.navSocial),
      _NavItem(icon: Icons.person_outline, activeIcon: Icons.person, label: AppLocalizations.of(context)!.navProfile),
    ];

    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        border: Border(
          top: BorderSide(color: AppColors.outlineVariant, width: 1),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: items.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            final isActive = index == currentIndex;
            return Expanded(
              child: InkWell(
                onTap: () => onTap(index),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      isActive ? item.activeIcon : item.icon,
                      color: isActive ? AppColors.primaryFixed : AppColors.onSurfaceVariant,
                      size: 24,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      item.label,
                      style: AppTypography.labelSmall.copyWith(
                        color: isActive ? AppColors.primaryFixed : AppColors.onSurfaceVariant,
                        fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;

  const _NavItem({required this.icon, required this.activeIcon, required this.label});
}
