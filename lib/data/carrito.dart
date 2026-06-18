import 'package:flutter/foundation.dart';
import '../modelos/juego.dart';

class CartItem {
  final Juego juego;
  int qty;
  final double unitPrice;

  CartItem({
    required this.juego,
    required this.qty,
    required this.unitPrice,
  });

  double get total => unitPrice * qty;
}

class CarritoStore {
  // key: juego.id
  static final ValueNotifier<Map<String, CartItem>> items =
      ValueNotifier<Map<String, CartItem>>({});

  static bool contains(String juegoId) => items.value.containsKey(juegoId);

  static int totalUnits() {
    int sum = 0;
    for (final it in items.value.values) {
      sum += it.qty;
    }
    return sum;
  }

  static int distinctItems() => items.value.length;

  static double subtotal() {
    double sum = 0;
    for (final it in items.value.values) {
      sum += it.total;
    }
    return sum;
  }

  static double iva({double rate = 0.21}) => subtotal() * rate;

  static double total({double rate = 0.21}) => subtotal() + iva(rate: rate);

  static void add(Juego juego, {double? unitPrice, int qty = 1}) {
    final map = Map<String, CartItem>.from(items.value);
    final existing = map[juego.id];
    if (existing != null) {
      existing.qty += qty;
    } else {
      map[juego.id] = CartItem(
        juego: juego,
        qty: qty,
        unitPrice: unitPrice ?? _basePriceFor(juego),
      );
    }
    items.value = map;
  }

  static void setQty(String juegoId, int qty) {
    final map = Map<String, CartItem>.from(items.value);
    final it = map[juegoId];
    if (it == null) return;
    if (qty <= 0) {
      map.remove(juegoId);
    } else {
      it.qty = qty;
    }
    items.value = map;
  }

  static void inc(String juegoId) {
    final map = Map<String, CartItem>.from(items.value);
    final it = map[juegoId];
    if (it == null) return;
    it.qty += 1;
    items.value = map;
  }

  static void dec(String juegoId) {
    final map = Map<String, CartItem>.from(items.value);
    final it = map[juegoId];
    if (it == null) return;
    it.qty -= 1;
    if (it.qty <= 0) map.remove(juegoId);
    items.value = map;
  }

  static void remove(String juegoId) {
    final map = Map<String, CartItem>.from(items.value);
    map.remove(juegoId);
    items.value = map;
  }

  static void clear() {
    items.value = {};
  }

  // misma lógica de precio que usabas en Home
  static double _basePriceFor(Juego j) {
    final typeBase = switch (j.tipo) {
      TipoJuego.rpg => 59.99,
      TipoJuego.accion => 49.99,
      TipoJuego.aventura => 44.99,
      TipoJuego.deportes => 39.99,
      TipoJuego.estrategia => 29.99,
      TipoJuego.indie => 19.99,
    };

    final yearDelta = (2026 - j.anio).clamp(0, 10) * 1.2;
    final price = (typeBase - yearDelta).clamp(9.99, 79.99);
    return double.parse(price.toStringAsFixed(2));
  }
}