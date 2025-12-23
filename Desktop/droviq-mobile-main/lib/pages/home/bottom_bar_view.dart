import 'dart:math' as math;

import 'package:drov/utils/config/extension/colors_extension.dart';
import 'package:flutter/material.dart';

class BottomNavItem {
  BottomNavItem({
    required this.icon,
    required this.index,
  });

  final IconData icon;
  final int index;
}

class BottomBarView extends StatefulWidget {
  const BottomBarView({
    super.key,
    required this.items,
    required this.onItemSelected,
    this.onCenterTap,
    this.initialIndex = 0,
  });

  final List<BottomNavItem> items;
  final ValueChanged<int> onItemSelected;
  final VoidCallback? onCenterTap;
  final int initialIndex;

  @override
  State<BottomBarView> createState() => _BottomBarViewState();
}

class _BottomBarViewState extends State<BottomBarView>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: AlignmentDirectional.bottomCenter,
      children: <Widget>[
        AnimatedBuilder(
          animation: _animationController,
          builder: (BuildContext context, Widget? child) {
            final radius = Tween<double>(begin: 0.0, end: 1.0)
                    .animate(CurvedAnimation(
                      parent: _animationController,
                      curve: Curves.fastOutSlowIn,
                    ))
                    .value *
                38.0;

            return PhysicalShape(
              color: context.backgroundElevated,
              elevation: 16.0,
              clipper: _TabClipper(radius: radius),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  SizedBox(
                    height: 62,
                    child: Padding(
                      padding: const EdgeInsets.only(
                        left: 8,
                        right: 8,
                        top: 4,
                      ),
                      child: Row(
                        children: <Widget>[
                          _buildTab(context, widget.items[0]),
                          _buildTab(context, widget.items[1]),
                          SizedBox(
                            width: Tween<double>(begin: 0.0, end: 1.0)
                                    .animate(
                                      CurvedAnimation(
                                        parent: _animationController,
                                        curve: Curves.fastOutSlowIn,
                                      ),
                                    )
                                    .value *
                                64.0,
                          ),
                          _buildTab(context, widget.items[2]),
                          _buildTab(context, widget.items[3]),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: MediaQuery.of(context).padding.bottom),
                ],
              ),
            );
          },
        ),
        // Center FAB-style button
        Padding(
          padding:
              EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
          child: SizedBox(
            width: 38 * 2.0,
            height: 38 + 62.0,
            child: Container(
              alignment: Alignment.topCenter,
              color: Colors.transparent,
              child: SizedBox(
                width: 38 * 2.0,
                height: 38 * 2.0,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ScaleTransition(
                    alignment: Alignment.center,
                    scale: Tween<double>(begin: 0.0, end: 1.0).animate(
                      CurvedAnimation(
                        parent: _animationController,
                        curve: Curves.fastOutSlowIn,
                      ),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [context.yellowDark, context.yellowLight],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        shape: BoxShape.circle,
                        boxShadow: <BoxShadow>[
                          BoxShadow(
                            color: context.yellowDark.withValues(alpha: 0.4),
                            offset: const Offset(8.0, 16.0),
                            blurRadius: 16.0,
                          ),
                        ],
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          splashColor: Colors.white.withValues(alpha: 0.1),
                          highlightColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          onTap: widget.onCenterTap,
                          child: Icon(
                            Icons.add,
                            color: Colors.white,
                            size: 30,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTab(BuildContext context, BottomNavItem item) {
    final isSelected = _selectedIndex == item.index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedIndex = item.index;
          });
          widget.onItemSelected(item.index);
        },
        child: Center(
          child: AnimatedScale(
            duration: const Duration(milliseconds: 200),
            scale: isSelected ? 1.1 : 1.0,
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: isSelected
                    ? context.yellow.withValues(alpha: 0.15)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                item.icon,
                color: isSelected ? context.yellow : context.textSecondary,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TabClipper extends CustomClipper<Path> {
  _TabClipper({this.radius = 38.0});

  final double radius;

  @override
  Path getClip(Size size) {
    final Path path = Path();

    final double v = radius * 2;
    path.lineTo(0, 0);
    path.arcTo(Rect.fromLTWH(0, 0, radius, radius), _degreeToRadians(180),
        _degreeToRadians(90), false);
    path.arcTo(
        Rect.fromLTWH(
            ((size.width / 2) - v / 2) - radius + v * 0.04, 0, radius, radius),
        _degreeToRadians(270),
        _degreeToRadians(70),
        false);

    path.arcTo(
        Rect.fromLTWH((size.width / 2) - v / 2, -v / 2, v, v),
        _degreeToRadians(160),
        _degreeToRadians(-140),
        false);

    path.arcTo(
        Rect.fromLTWH(
            (size.width - ((size.width / 2) - v / 2)) - v * 0.04, 0, radius, radius),
        _degreeToRadians(200),
        _degreeToRadians(70),
        false);
    path.arcTo(Rect.fromLTWH(size.width - radius, 0, radius, radius),
        _degreeToRadians(270), _degreeToRadians(90), false);
    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(_TabClipper oldClipper) => true;

  double _degreeToRadians(double degree) {
    return (math.pi / 180) * degree;
  }
}


