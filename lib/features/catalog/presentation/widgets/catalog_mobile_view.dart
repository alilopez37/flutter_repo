import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

class CatalogMobileView extends StatelessWidget {
  const CatalogMobileView({super.key});

  @override
  Widget build(BuildContext context) {
    // Patrón adaptativo por plataforma (Material vs Cupertino para loaders/diálogos)
    final Widget loadingIndicator = kIsWeb
        ? const CircularProgressIndicator() // Por defecto en Web
        : (Theme.of(context).platform == TargetPlatform.iOS
        ? const CupertinoActivityIndicator()
        : const CircularProgressIndicator());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Catálogo Móvil'),
        elevation: 0,
      ),
      body: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: 15,
          itemBuilder: (context, index) => Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: const Icon(Icons.shopping_bag_outlined),
              title: Text('Producto Premium #$index'),
              subtitle: const Text('\$99.99 USD'),
              trailing: loadingIndicator, // Adaptativo nativo
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favoritos'),
        ],
      ),
    );
  }
}