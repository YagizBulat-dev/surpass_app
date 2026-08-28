import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/router/app_router.dart';
import '../../core/constants/app_colors.dart';
import 'custom_nav_bar.dart';

class MainShell extends ConsumerStatefulWidget {
  final Widget child;

  const MainShell({required this.child, super.key});

  @override
  ConsumerState<MainShell> createState() => _MainShellState();
}

class _MainShellState extends ConsumerState<MainShell>
    with SingleTickerProviderStateMixin {
  late AnimationController _robotAnimController;
  late Animation<double> _robotRotation;
  late Animation<double> _robotBounce;

  Offset? _buttonPosition;
  bool _isDragging = false;
  bool _tapLock = false;
  final double _buttonSize = 56;

  @override
  void initState() {
    super.initState();
    _robotAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _robotRotation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0, end: -0.25), weight: 1),
      TweenSequenceItem(tween: Tween(begin: -0.25, end: 0.25), weight: 2),
      TweenSequenceItem(tween: Tween(begin: 0.25, end: -0.15), weight: 2),
      TweenSequenceItem(tween: Tween(begin: -0.15, end: 0.15), weight: 2),
      TweenSequenceItem(tween: Tween(begin: 0.15, end: 0), weight: 1),
    ]).animate(CurvedAnimation(
      parent: _robotAnimController,
      curve: Curves.easeInOut,
    ));

    _robotBounce = Tween<double>(begin: 0, end: -8).animate(
      CurvedAnimation(
        parent: _robotAnimController,
        curve: const Interval(0, 0.4, curve: Curves.easeOut),
      ),
    );
  }

  @override
  void dispose() {
    _robotAnimController.dispose();
    super.dispose();
  }

  void _onRobotTap() {
    if (_tapLock) return;
    _tapLock = true;
    Future.delayed(const Duration(milliseconds: 200), () => _tapLock = false);
    _robotAnimController.forward(from: 0).then((_) {
      if (mounted) {
        context.push('/ai-coach');
      }
    });
  }

  int _getIndex(String location) {
    if (location.startsWith('/dashboard')) return 0;
    if (location.startsWith('/workout')) return 1;
    if (location.startsWith('/insights')) return 2;
    if (location.startsWith('/social')) return 3;
    if (location.startsWith('/profile')) return 4;
    return 0;
  }

  void _onNavTap(int index) {
    const paths = ['/dashboard', '/workout', '/insights', '/social', '/profile'];
    ref.read(goRouterProvider).go(paths[index]);
  }

  Offset _getInitialPosition(Size screenSize) {
    final halfButton = _buttonSize / 2;
    final leftX = 16.0;
    final topHalfCenterY = (screenSize.height / 4) - halfButton;
    return Offset(leftX, topHalfCenterY);
  }

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    final currentIndex = _getIndex(location);
    final showAiButton = currentIndex == 0 || currentIndex == 1;

    return Scaffold(
      body: Stack(
        children: [
          widget.child,
          if (showAiButton) _buildDraggableAiButton(),
        ],
      ),
      bottomNavigationBar: CustomNavBar(
        currentIndex: currentIndex,
        onTap: (index) => _onNavTap(index),
      ),
    );
  }

  Widget _buildDraggableAiButton() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenSize = Size(constraints.maxWidth, constraints.maxHeight);
        _buttonPosition ??= _getInitialPosition(screenSize);

        final maxX = screenSize.width - _buttonSize;
        final maxY = screenSize.height - _buttonSize;
        final clampedX = _buttonPosition!.dx.clamp(0.0, maxX);
        final clampedY = _buttonPosition!.dy.clamp(0.0, maxY);

        return Stack(
          children: [
            Positioned(
              left: clampedX,
              top: clampedY,
              child: GestureDetector(
                onPanStart: (_) {
                  _isDragging = false;
                },
                onPanUpdate: (details) {
                  setState(() {
                    _isDragging = true;
                    final newX = (_buttonPosition!.dx + details.delta.dx)
                        .clamp(0.0, maxX);
                    final newY = (_buttonPosition!.dy + details.delta.dy)
                        .clamp(0.0, maxY);
                    _buttonPosition = Offset(newX, newY);
                  });
                },
                onPanEnd: (_) {
                  Future.delayed(const Duration(milliseconds: 50), () {
                    _isDragging = false;
                  });
                },
                onTap: () {
                  if (!_isDragging) {
                    _onRobotTap();
                  }
                },
                child: AnimatedBuilder(
                  animation: _robotAnimController,
                  builder: (context, child) {
                    return Transform.translate(
                      offset: Offset(0, _robotBounce.value),
                      child: Transform.rotate(
                        angle: _robotRotation.value,
                        child: child,
                      ),
                    );
                  },
                  child: Container(
                    width: _buttonSize,
                    height: _buttonSize,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.surfaceContainerHigh,
                      border: Border.all(
                        color: AppColors.primaryFixed,
                        width: 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primaryFixed.withOpacity(0.3),
                          blurRadius: 15,
                        ),
                      ],
                    ),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        const Icon(
                          Icons.smart_toy,
                          color: AppColors.primaryFixed,
                          size: 28,
                        ),
                        Positioned(
                          top: 0,
                          right: 0,
                          child: Container(
                            width: 14,
                            height: 14,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.primaryFixed,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
