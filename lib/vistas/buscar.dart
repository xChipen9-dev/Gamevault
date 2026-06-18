import 'package:flutter/material.dart';

class BuscarVista extends StatelessWidget {
  const BuscarVista({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Buscar')),
      body: const Center(child: Text('Aquí irá el buscador + filtros')),
    );
  }
}
