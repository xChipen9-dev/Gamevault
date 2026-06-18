import 'package:flutter/foundation.dart';
import 'prefs_service.dart';

class FavoritosStore {
  FavoritosStore._();

  static final ValueNotifier<Set<String>> favoritos =
      ValueNotifier<Set<String>>({});

  static Future<void> init() async {
    favoritos.value = await PrefsService.loadFavIds(); // ✅ carga guardados
  }

  static bool esFavorito(String id) => favoritos.value.contains(id);

  static void toggle(String id) {
    final copy = Set<String>.from(favoritos.value);
    if (copy.contains(id)) {
      copy.remove(id);
    } else {
      copy.add(id);
    }
    favoritos.value = copy;
    PrefsService.saveFavIds(copy); // ✅ guarda
  }
}
