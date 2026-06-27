import 'package:flutter/material.dart';

class CatalogDesktopView extends StatelessWidget {
  const CatalogDesktopView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Adaptabilidad: Los sistemas de escritorio usan barras laterales, no inferiores
          NavigationRail(
            selectedIndex: 0,
            labelType: NavigationRailLabelType.all,
            destinations: const [
              NavigationRailDestination(icon: Icon(Icons.home), label: Text('Inicio')),
              NavigationRailDestination(icon: Icon(Icons.favorite), label: Text('Favoritos')),
            ],
            onDestinationSelected: (index) {},
          ),
          const VerticalDivider(width: 1),

          // El cuerpo del catálogo se adapta responsivamente en forma de Grid
          Expanded(
            child: CustomScrollView(
              slivers: [
                const SliverAppBar(
                  pinned: true,
                  title: Text('Catálogo Corporativo (Desktop)'),
                ),
                SliverPadding(
                  padding: const EdgeInsets.all(24),
                  sliver: SliverGrid(
                    // Configuración responsiva: calcula cuántas columnas caben según el espacio real
                    gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 300, // Ancho máximo deseado por cada tarjeta
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 16,
                      childAspectRatio: 0.85, // Proporción de la tarjeta
                    ),
                    delegate: SliverChildBuilderDelegate(
                          (context, index) => Container(
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.computer, size: 48),
                            const SizedBox(height: 12),
                            Text('Estación de Trabajo #$index', style: const TextStyle(fontWeight: FontWeight.bold)),
                            const Text('\$1,249.00 USD'),
                          ],
                        ),
                      ),
                      childCount: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}