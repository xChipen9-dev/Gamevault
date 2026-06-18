import 'package:flutter/material.dart';
import 'home.dart';
import 'buscar.dart';
import 'package:gamevault/vistas/favoritos.dart';
import 'perfil.dart';

class ShellVista extends StatefulWidget {
  static const routeName = '/shell';
  const ShellVista({super.key});

  @override
  State<ShellVista> createState() => _ShellVistaState();
}

class _ShellVistaState extends State<ShellVista> {
  int index = 0;

  final pages = const [
    HomeVista(),
    BuscarVista(),
    FavoritosVista(),
    PerfilVista(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) => setState(() => index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.grid_view), label: 'Inicio'),
          NavigationDestination(icon: Icon(Icons.search), label: 'Buscar'),
          NavigationDestination(icon: Icon(Icons.favorite_border), label: 'Favoritos'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Perfil'),
        ],
      ),
    );
  }
}
