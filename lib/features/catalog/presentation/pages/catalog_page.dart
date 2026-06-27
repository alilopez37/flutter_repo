import 'package:flutter/material.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/catalog_mobile_view.dart';
import '../widgets/catalog_desktop_view.dart';

class CatalogPage extends StatelessWidget {
  const CatalogPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Aquí se inyectaría el BLoC usando un BlocProvider si fuera necesario.
    // Ejemplo: return BlocProvider(create: (...) => sl<CatalogBloc>(), child: ...);

    return const ResponsiveLayout(
      mobileView: CatalogMobileView(),
      desktopView: CatalogDesktopView(),
    );
  }
}