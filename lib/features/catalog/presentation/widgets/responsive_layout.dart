import 'package:flutter/material.dart';

class ResponsiveLayout extends StatelessWidget {
  final Widget mobileView;
  final Widget? tabletView;
  final Widget desktopView;

  const ResponsiveLayout({
    super.key,
    required this.mobileView,
    required this.desktopView,
    this.tabletView,
  });

  // Métodos estáticos útiles para consultas rápidas en elementos menores
  static bool isMobile(BuildContext context) => MediaQuery.sizeOf(context).width < 600;
  static bool isTablet(BuildContext context) => MediaQuery.sizeOf(context).width >= 600 && MediaQuery.sizeOf(context).width <= 1024;
  static bool isDesktop(BuildContext context) => MediaQuery.sizeOf(context).width > 1024;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 1024) {
          return desktopView;
        } else if (constraints.maxWidth >= 600) {
          return tabletView ?? mobileView; // Degrada a móvil si no hay tablet definida
        } else {
          return mobileView;
        }
      },
    );
  }
}