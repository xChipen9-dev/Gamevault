import 'package:flutter/material.dart';
import '../data/carrito.dart';
import '../modelos/juego.dart';
import 'detalle.dart';

class CarritoVista extends StatelessWidget {
  static const routeName = '/carrito';

  static const _bg = Color(0xFF0F1115);
  static const _surface = Color(0xFF151A22);
  static const _surface2 = Color(0xFF1B2230);
  static const _accent = Color(0xFFFF6A00);

  const CarritoVista({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: _surface,
        elevation: 0,
        title: const Text('Carrito', style: TextStyle(fontWeight: FontWeight.w900)),
        actions: [
          ValueListenableBuilder<Map<String, CartItem>>(
            valueListenable: CarritoStore.items,
            builder: (_, map, __) {
              final enabled = map.isNotEmpty;
              return TextButton.icon(
                onPressed: !enabled ? null : () => _confirmClear(context),
                icon: const Icon(Icons.delete_outline),
                label: const Text('Vaciar'),
                style: TextButton.styleFrom(
                  foregroundColor: enabled ? Colors.white : Colors.white38,
                ),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ValueListenableBuilder<Map<String, CartItem>>(
        valueListenable: CarritoStore.items,
        builder: (_, map, __) {
          if (map.isEmpty) {
            return _EmptyCart(accent: _accent, surface: _surface, surface2: _surface2);
          }

          final items = map.values.toList();

          return LayoutBuilder(
            builder: (context, c) {
              final wide = c.maxWidth >= 980;

              final list = _CartList(
                items: items,
                surface: _surface,
                surface2: _surface2,
                accent: _accent,
                onOpen: (j) => Navigator.pushNamed(
                  context,
                  DetalleVista.routeName,
                  arguments: j,
                ),
              );

              final summary = _Summary(surface: _surface, surface2: _surface2, accent: _accent);

              if (!wide) {
                return ListView(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                  children: [list, const SizedBox(height: 12), summary],
                );
              }

              return Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: list),
                    const SizedBox(width: 12),
                    SizedBox(width: 380, child: summary),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _confirmClear(BuildContext context) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.6),
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          constraints: const BoxConstraints(maxWidth: 440),
          decoration: BoxDecoration(
            color: _surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: Colors.white12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.45),
                blurRadius: 22,
                offset: const Offset(0, 14),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Row(
                  children: [
                    Icon(Icons.warning_amber_rounded, color: Colors.white70),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Vaciar carrito',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          fontSize: 18,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                const Text(
                  '¿Seguro que quieres eliminar todos los productos del carrito?',
                  style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.white,
                          side: const BorderSide(color: Colors.white12),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        child: const Text('Cancelar', style: TextStyle(fontWeight: FontWeight.w800)),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: FilledButton(
                        onPressed: () {
                          CarritoStore.clear();
                          Navigator.pop(context);
                        },
                        style: FilledButton.styleFrom(
                          backgroundColor: _accent,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        child: const Text('Vaciar', style: TextStyle(fontWeight: FontWeight.w900)),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _EmptyCart extends StatelessWidget {
  final Color accent;
  final Color surface;
  final Color surface2;

  const _EmptyCart({required this.accent, required this.surface, required this.surface2});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 520),
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white12),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: accent.withOpacity(0.16),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: accent.withOpacity(0.35)),
              ),
              child: Icon(Icons.shopping_cart_outlined, color: accent, size: 26),
            ),
            const SizedBox(height: 12),
            const Text(
              'Tu carrito está vacío',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 18),
            ),
            const SizedBox(height: 6),
            const Text(
              'Añade juegos desde la ficha de producto para verlos aquí.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 14),
            FilledButton(
              onPressed: () => Navigator.pop(context),
              style: FilledButton.styleFrom(
                backgroundColor: accent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              ),
              child: const Text('Seguir comprando', style: TextStyle(fontWeight: FontWeight.w900)),
            ),
          ],
        ),
      ),
    );
  }
}

class _CartList extends StatelessWidget {
  final List<CartItem> items;
  final Color surface;
  final Color surface2;
  final Color accent;
  final void Function(Juego juego) onOpen;

  const _CartList({
    required this.items,
    required this.surface,
    required this.surface2,
    required this.accent,
    required this.onOpen,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
            child: Row(
              children: [
                const Icon(Icons.receipt_long_outlined, color: Colors.white70),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text(
                    'Productos',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 16),
                  ),
                ),
                ValueListenableBuilder<Map<String, CartItem>>(
                  valueListenable: CarritoStore.items,
                  builder: (_, __, ___) {
                    final units = CarritoStore.totalUnits();
                    return Text('$units uds.',
                        style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.w700));
                  },
                ),
              ],
            ),
          ),
          const Divider(color: Colors.white12, height: 1),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            separatorBuilder: (_, __) => const Divider(color: Colors.white12, height: 1),
            itemBuilder: (context, i) {
              final it = items[i];
              final j = it.juego;

              return InkWell(
                onTap: () => onOpen(j),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: Image.network(
                          j.imagenUrl,
                          width: 86,
                          height: 86,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            width: 86,
                            height: 86,
                            color: surface2,
                            child: const Icon(Icons.broken_image_outlined, color: Colors.white70),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              j.titulo,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${j.plataforma} • ${j.anio}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.w600, fontSize: 12),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                _qtyBtn(icon: Icons.remove, surface2: surface2, onTap: () => CarritoStore.dec(j.id)),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 10),
                                  child: Text('${it.qty}',
                                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900)),
                                ),
                                _qtyBtn(icon: Icons.add, surface2: surface2, onTap: () => CarritoStore.inc(j.id)),
                                const SizedBox(width: 10),
                                InkWell(
                                  borderRadius: BorderRadius.circular(12),
                                  onTap: () => CarritoStore.remove(j.id),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                    decoration: BoxDecoration(
                                      color: surface2,
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(color: Colors.white12),
                                    ),
                                    child: const Row(
                                      children: [
                                        Icon(Icons.delete_outline, color: Colors.white70, size: 18),
                                        SizedBox(width: 6),
                                        Text('Eliminar',
                                            style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w700)),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('${it.unitPrice.toStringAsFixed(2)} €',
                              style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.w700, fontSize: 12)),
                          const SizedBox(height: 6),
                          Text('${it.total.toStringAsFixed(2)} €',
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 16)),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  static Widget _qtyBtn({
    required IconData icon,
    required Color surface2,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: surface2,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white12),
        ),
        child: Icon(icon, color: Colors.white, size: 18),
      ),
    );
  }
}

class _Summary extends StatelessWidget {
  final Color surface;
  final Color surface2;
  final Color accent;

  const _Summary({required this.surface, required this.surface2, required this.accent});

  String _money(double v) => v.toStringAsFixed(2);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white12),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
        child: ValueListenableBuilder<Map<String, CartItem>>(
          valueListenable: CarritoStore.items,
          builder: (_, map, __) {
            final sub = CarritoStore.subtotal();
            final iva = CarritoStore.iva(rate: 0.21);
            final tot = CarritoStore.total(rate: 0.21);
            final enabled = map.isNotEmpty;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: accent.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: accent.withOpacity(0.35)),
                      ),
                      child: Icon(Icons.shopping_bag_outlined, color: accent, size: 18),
                    ),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text('Resumen',
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 16)),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _line('Subtotal', '${_money(sub)} €'),
                _line('IVA (21%)', '${_money(iva)} €'),
                const SizedBox(height: 8),
                const Divider(color: Colors.white12, height: 1),
                const SizedBox(height: 10),
                _line('Total', '${_money(tot)} €', big: true),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: !enabled
                        ? null
                        : () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Pago realizado (demo). ¡Gracias!')),
                            );
                            CarritoStore.clear();
                          },
                    style: FilledButton.styleFrom(
                      backgroundColor: accent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                    child: const Text('Pagar', style: TextStyle(fontWeight: FontWeight.w900)),
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: surface2,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _Bullet(text: 'Pago seguro (demo)'),
                      _Bullet(text: 'Entrega inmediata (demo)'),
                      _Bullet(text: 'Soporte 24/7 (demo)'),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _line(String left, String right, {bool big = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              left,
              style: TextStyle(
                color: big ? Colors.white : Colors.white70,
                fontWeight: big ? FontWeight.w900 : FontWeight.w700,
              ),
            ),
          ),
          Text(
            right,
            style: TextStyle(
              color: Colors.white,
              fontWeight: big ? FontWeight.w900 : FontWeight.w800,
              fontSize: big ? 18 : 14,
            ),
          ),
        ],
      ),
    );
  }
}

class _Bullet extends StatelessWidget {
  final String text;
  const _Bullet({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          const Icon(Icons.check_circle_outline, color: Colors.white70, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text, style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}