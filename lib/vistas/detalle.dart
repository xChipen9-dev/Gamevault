import 'package:flutter/material.dart';
import '../modelos/juego.dart';
import '../data/favoritos.dart';
import '../data/carrito.dart';
import 'carrito.dart';

class DetalleVista extends StatelessWidget {
  static const routeName = '/detalle';
  final Juego juego;

  const DetalleVista({super.key, required this.juego});

  static const _bg = Color(0xFF0F1115);
  static const _surface = Color(0xFF151A22);
  static const _surface2 = Color(0xFF1B2230);
  static const _accent = Color(0xFFFF6A00);

  @override
  Widget build(BuildContext context) {
    final heroTag = 'game_${juego.titulo}_${juego.plataforma}_${juego.anio}';

    final w = MediaQuery.of(context).size.width;
    final isWide = w >= 980;

    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: _surface,
        elevation: 0,
        automaticallyImplyLeading: false,
        titleSpacing: 16,
        title: Row(
          children: [
            _IconCircleButton(
              icon: Icons.arrow_back,
              tooltip: 'Volver',
              bg: _surface2,
              fg: Colors.white,
              onTap: () => Navigator.pop(context),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                juego.titulo,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 16,
                  letterSpacing: 0.2,
                ),
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ValueListenableBuilder<Set<String>>(
              valueListenable: FavoritosStore.favoritos,
              builder: (_, favs, __) {
                final isFav = favs.contains(juego.id);
                return _IconCircleButton(
                  icon: isFav ? Icons.favorite : Icons.favorite_border,
                  tooltip: isFav ? 'Quitar de favoritos' : 'Añadir a favoritos',
                  bg: _surface2,
                  fg: isFav ? Colors.redAccent : Colors.white,
                  onTap: () => FavoritosStore.toggle(juego.id),
                );
              },
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 18),
        children: [
          isWide
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 6,
                      child: _HeroCard(heroTag: heroTag, juego: juego),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      flex: 4,
                      child: _SideCard(juego: juego),
                    ),
                  ],
                )
              : Column(
                  children: [
                    _HeroCard(heroTag: heroTag, juego: juego),
                    const SizedBox(height: 14),
                    _SideCard(juego: juego),
                  ],
                ),
          const SizedBox(height: 16),
          Container(
            decoration: BoxDecoration(
              color: _surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.white12),
            ),
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Descripción',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  juego.descripcion.trim().isEmpty
                      ? 'Sin descripción disponible (demo).'
                      : juego.descripcion,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontWeight: FontWeight.w600,
                    height: 1.35,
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

class _HeroCard extends StatelessWidget {
  final String heroTag;
  final Juego juego;

  const _HeroCard({required this.heroTag, required this.juego});

  static const _surface = Color(0xFF151A22);
  static const _surface2 = Color(0xFF1B2230);
  static const _accent = Color(0xFFFF6A00);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 360,
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white12),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Stack(
          children: [
            Positioned.fill(
              child: Hero(
                tag: heroTag,
                child: Image.network(
                  juego.imagenUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    color: _surface2,
                    child: const Center(
                      child: Icon(
                        Icons.broken_image_outlined,
                        color: Colors.white70,
                        size: 44,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black45,
                      Colors.transparent,
                      Colors.black87,
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              left: 14,
              right: 14,
              bottom: 14,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    juego.titulo,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 20,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      _Pill(
                        icon: Icons.videogame_asset_outlined,
                        text: juego.plataforma,
                        accent: _accent,
                      ),
                      _Pill(
                        icon: Icons.category_outlined,
                        text: tipoLabel(juego.tipo),
                        accent: _accent,
                      ),
                      _Pill(
                        icon: Icons.calendar_month_outlined,
                        text: juego.anio.toString(),
                        accent: _accent,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SideCard extends StatelessWidget {
  final Juego juego;
  const _SideCard({required this.juego});

  static const _surface = Color(0xFF151A22);
  static const _surface2 = Color(0xFF1B2230);
  static const _accent = Color(0xFFFF6A00);

  @override
  Widget build(BuildContext context) {
    final price = _fakePrice(juego);

    return Container(
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white12),
      ),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: _accent.withOpacity(0.14),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: _accent.withOpacity(0.35)),
                ),
                child: Icon(Icons.shopping_bag_outlined, color: _accent),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Text(
                  'Ficha de compra',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
            decoration: BoxDecoration(
              color: _surface2,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white12),
            ),
            child: Row(
              children: [
                const Text(
                  'Precio',
                  style: TextStyle(
                    color: Colors.white70,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                Text(
                  '${price.toStringAsFixed(2)} €',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // ✅ CARRITO REAL (con named param unitPrice)
          ValueListenableBuilder<Map<String, CartItem>>(
            valueListenable: CarritoStore.items,
            builder: (_, map, __) {
              final inCart = map.containsKey(juego.id);
              final qty = inCart ? map[juego.id]!.qty : 0;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {
                        CarritoStore.add(juego, unitPrice: price);

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              inCart
                                  ? 'Cantidad actualizada: ${qty + 1}'
                                  : '${juego.titulo} añadido al carrito',
                            ),
                            action: SnackBarAction(
                              label: 'Ver carrito',
                              onPressed: () => Navigator.pushNamed(
                                context,
                                CarritoVista.routeName,
                              ),
                            ),
                          ),
                        );
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: _accent,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Text(
                        inCart ? 'Añadir otra unidad' : 'Añadir al carrito',
                        style: const TextStyle(fontWeight: FontWeight.w900),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: !inCart
                          ? null
                          : () => Navigator.pushNamed(
                                context,
                                CarritoVista.routeName,
                              ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: BorderSide(color: _accent.withOpacity(0.45)),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Text(
                        inCart ? 'Ir al carrito ($qty)' : 'Ir al carrito',
                        style: const TextStyle(fontWeight: FontWeight.w900),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 10),

          // FAVORITOS
          ValueListenableBuilder<Set<String>>(
            valueListenable: FavoritosStore.favoritos,
            builder: (_, favs, __) {
              final isFav = favs.contains(juego.id);
              return SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => FavoritosStore.toggle(juego.id),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: BorderSide(color: _accent.withOpacity(0.45)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  icon: Icon(
                    isFav ? Icons.favorite : Icons.favorite_border,
                    color: isFav ? Colors.redAccent : Colors.white,
                  ),
                  label: Text(
                    isFav ? 'En favoritos' : 'Añadir a favoritos',
                    style: const TextStyle(fontWeight: FontWeight.w900),
                  ),
                ),
              );
            },
          ),

          const SizedBox(height: 14),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
            decoration: BoxDecoration(
              color: _surface2,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white12),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _InfoRow(icon: Icons.verified_user_outlined, text: 'Pago seguro (demo)'),
                SizedBox(height: 8),
                _InfoRow(icon: Icons.bolt_outlined, text: 'Entrega inmediata (demo)'),
                SizedBox(height: 8),
                _InfoRow(icon: Icons.support_agent_outlined, text: 'Soporte 24/7 (demo)'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  double _fakePrice(Juego j) {
    final base = switch (j.tipo) {
      TipoJuego.rpg => 59.99,
      TipoJuego.accion => 49.99,
      TipoJuego.aventura => 44.99,
      TipoJuego.deportes => 39.99,
      TipoJuego.estrategia => 29.99,
      TipoJuego.indie => 19.99,
    };
    final yearDelta = (2026 - j.anio).clamp(0, 10) * 1.2;
    final price = (base - yearDelta).clamp(9.99, 79.99);
    return double.parse(price.toStringAsFixed(2));
  }
}

class _Pill extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color accent;

  const _Pill({required this.icon, required this.text, required this.accent});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.28),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.white.withOpacity(0.18)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: accent),
          const SizedBox(width: 8),
          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;
  const _InfoRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.white70, size: 18),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              color: Colors.white70,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}

class _IconCircleButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final Color bg;
  final Color fg;
  final VoidCallback onTap;

  const _IconCircleButton({
    required this.icon,
    required this.tooltip,
    required this.bg,
    required this.fg,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: onTap,
        child: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: bg,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white12),
          ),
          child: Icon(icon, color: fg, size: 20),
        ),
      ),
    );
  }
}