import 'package:flutter/material.dart';
import 'vistas/home.dart';
import 'vistas/login.dart';
import 'vistas/registro.dart';
import 'vistas/detalle.dart';
import 'modelos/juego.dart';

import 'data/favoritos.dart';
import 'data/fake_auth.dart';
import 'vistas/carrito.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FavoritosStore.init();
  await FakeAuthStore.init();
  runApp(const GameVaultApp());
}

class GameVaultApp extends StatelessWidget {
  const GameVaultApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GameVault',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const HomeVista(), // ARRANCA EL HOME 
      routes: {
        HomeVista.routeName: (_) => const HomeVista(),
        LoginVista.routeName: (_) => const LoginVista(),
        RegistroVista.routeName: (_) => const RegistroVista(),
        CarritoVista.routeName: (_) => const CarritoVista(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == DetalleVista.routeName) {
          final juego = settings.arguments as Juego;
          return MaterialPageRoute(builder: (_) => DetalleVista(juego: juego));
        }
        return null;
      },
    );
  }
}
