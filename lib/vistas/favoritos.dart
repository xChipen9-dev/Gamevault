import 'package:flutter/material.dart';
import '../data/favoritos.dart';

class FavoritosVista extends StatelessWidget {
  const FavoritosVista({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favoritos')),
      body: ValueListenableBuilder<Set<String>>(
        valueListenable: FavoritosStore.favoritos,
        builder: (_, favs, __) {
          if (favs.isEmpty) {
            return const Center(
              child: Text('No tienes juegos en favoritos'),
            );
          }

          return ListView(
            children: favs
                .map(
                  (id) => ListTile(
                    leading: const Icon(Icons.favorite, color: Colors.red),
                    title: Text(id),
                  ),
                )
                .toList(),
          );
        },
      ),
    );
  }
}
