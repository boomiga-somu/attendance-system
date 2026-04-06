import 'package:flutter/material.dart';
import '../core/app_colors.dart';

/// Modern pill-shaped toggle for Student/Teacher selection
class RoleToggle extends StatefulWidget {
  final bool isStudent;
  final ValueChanged<bool> onChanged;

  const RoleToggle({
    super.key,
    required this.isStudent,
    required this.onChanged,
  });

  @override
  State<RoleToggle> createState() => _RoleToggleState();
}

class _RoleToggleState extends State<RoleToggle>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );
    _slideAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
    
    if (!widget.isStudent) {
      _controller.value = 1.0;
    }
  }

  @override
  void didUpdateWidget(RoleToggle oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isStudent != oldWidget.isStudent) {
      if (widget.isStudent) {
        _controller.reverse();
      } else {
        _controller.forward();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: AppColors.deepBlueCard,
        borderRadius: BorderRadius.circular(25),
      ),
      child: Stack(
        children: [
          // Sliding indicator
          AnimatedBuilder(
            animation: _slideAnimation,
            builder: (context, child) {
              return Positioned(
                left: _slideAnimation.value *
                    (MediaQuery.of(context).size.width - 96) / 2,
                top: 4,
                bottom: 4,
                child: Container(
                  width: (MediaQuery.of(context).size.width - 96) / 2,
                  decoration: BoxDecoration(
                    color: AppColors.yellow,
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.yellow.withOpacity(0.4),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          // Toggle buttons
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => widget.onChanged(true),
                  child: Container(
                    color: Colors.transparent,
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.school_rounded,
                            size: 20,
                            color: widget.isStudent
                                ? AppColors.black
                                : AppColors.grey,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Student',
                            style: TextStyle(
                                color: widget.isStudent
                                  ? AppColors.deepBlue
                                  : AppColors.grey,
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () => widget.onChanged(false),
                  child: Container(
                    color: Colors.transparent,
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.person_rounded,
                            size: 20,
                            color: !widget.isStudent
                                ? AppColors.black
                                : AppColors.grey,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Teacher',
                            style: TextStyle(
                              color: !widget.isStudent
                                  ? AppColors.deepBlue
                                  : AppColors.grey,
                              fontWeight: FontWeight.w600,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// AnimatedBuilder wrapper
class AnimatedBuilder extends AnimatedWidget {
  final Widget Function(BuildContext context, Widget? child) builder;

  const AnimatedBuilder({
    super.key,
    required Animation<double> animation,
    required this.builder,
  }) : super(listenable: animation);

  @override
  Widget build(BuildContext context) {
    return builder(context, null);
  }
}
