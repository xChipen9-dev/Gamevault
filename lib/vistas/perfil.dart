import 'package:flutter/material.dart';
import '../data/fake_auth.dart';

class PerfilVista extends StatelessWidget {
  const PerfilVista({super.key});

  @override
  Widget build(BuildContext context) {
    final p = FakeAuthStore.perfilActual;

    return Scaffold(
      appBar: AppBar(title: const Text('Perfil')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: p == null
            ? const Center(child: Text('No hay usuario registrado'))
            : Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${p.nombre} ${p.apellidos}',
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 8),
                      Text('Email: ${p.email}'),
                      Text('Teléfono: ${p.telefono}'),
                      Text('Edad: ${p.edad}'),
                      Text('País: ${p.pais}'),
                      Text('Ciudad: ${p.ciudad}'),
                      Text('Nick: ${p.nick}'),
                      Text('Plataforma favorita: ${p.plataformaFavorita}'),
                      Text('Género favorito: ${p.generoFavorito}'),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
