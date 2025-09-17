import 'package:flutter/material.dart';

class LowerCenterDockedFabLocation extends FloatingActionButtonLocation {
  const LowerCenterDockedFabLocation({this.offsetY = 8});
  final double offsetY; // positive = push down

  @override
  Offset getOffset(ScaffoldPrelayoutGeometry g) {
    final double fabX =
        (g.scaffoldSize.width - g.floatingActionButtonSize.width) / 2.0;

    // Base docked position uses contentBottom (top of BottomAppBar region)
    final double fabY =
        g.contentBottom - g.floatingActionButtonSize.height / 2.0 + offsetY;

    return Offset(fabX, fabY);
  }
}