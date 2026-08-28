import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/typography.dart';
import '../../core/constants/spacing.dart';

class SegmentedControl extends ConsumerStatefulWidget {
  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  const SegmentedControl({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onChanged,
  });

  @override
  ConsumerState<SegmentedControl> createState() => _SegmentedControlState();
}

class _SegmentedControlState extends ConsumerState<SegmentedControl>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 300));
    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );
    _controller.value = widget.selectedIndex.toDouble();
  }

  @override
  void didUpdateWidget(covariant SegmentedControl oldWidget) {
    super.didUpdateWidget(oldWidget);
    _controller.animateTo(widget.selectedIndex.toDouble());
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final containerWidth = screenWidth - AppSpacing.marginMobile * 2;
    final itemWidth = containerWidth / widget.labels.length;

    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        border: Border.all(color: AppColors.surfaceContainerHighest),
      ),
      child: Stack(
        children: [
          AnimatedBuilder(
            animation: _animation,
            builder: (context, child) {
              return Positioned(
                left: 4 + _animation.value * itemWidth,
                top: 4,
                bottom: 4,
                width: itemWidth - 8,
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.primaryFixed,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  ),
                ),
              );
            },
          ),
          Row(
            children: widget.labels.asMap().entries.map((entry) {
              final index = entry.key;
              final label = entry.value;
              return Expanded(
                child: TextButton(
                  onPressed: () => widget.onChanged(index),
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    ),
                  ),
                  child: Text(
                    label,
                    style: AppTypography.labelBold.copyWith(
                      color: index == widget.selectedIndex
                          ? AppColors.onPrimaryFixed
                          : AppColors.secondary,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
