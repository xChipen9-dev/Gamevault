import 'dart:math';
import 'package:flutter/material.dart';
import '../data/fake_auth.dart';
import '../data/favoritos.dart';
import '../data/simular_juego.dart';
import '../modelos/juego.dart';
import 'detalle.dart';
import 'login.dart';
import '../modelos/perfil_usuario.dart';
import '../data/carrito.dart';
import 'carrito.dart';

class HomeVista extends StatefulWidget {
  static const routeName = '/home';
  const HomeVista({super.key});

  @override
  State<HomeVista> createState() => _HomeVistaState();
}

class _HomeVistaState extends State<HomeVista> {
  static const _bg = Color(0xFF0F1115);
  static const _surface = Color(0xFF151A22);
  static const _surface2 = Color(0xFF1B2230);
  static const _accent = Color(0xFFFF6A00);
  final GlobalKey _accountBtnKey = GlobalKey();

  String _plataforma = 'Todas';

  void _openAccountMenu(BuildContext context) async {
    final perfil = FakeAuthStore.perfilActual;

    final box = _accountBtnKey.currentContext!.findRenderObject() as RenderBox;
    final overlay = Overlay.of(context).context.findRenderObject() as RenderBox;

    final pos = box.localToGlobal(Offset.zero, ancestor: overlay);
    final rect = RelativeRect.fromRect(
      Rect.fromLTWH(pos.dx, pos.dy, box.size.width, box.size.height),
      Offset.zero & overlay.size,
    );

    await showMenu(
      context: context,
      color: const Color(0xFF151A22),
      elevation: 12,
      position: rect,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Colors.white12),
      ),
      items: [
        PopupMenuItem(
          enabled: false,
          padding: EdgeInsets.zero,
          child: SizedBox(
            width: 320,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
              child: perfil == null
                  ? _AccountMenuLoggedOut(context)
                  : _AccountMenuLoggedIn(context, perfil),
            ),
          ),
        ),
      ],
    );

    setState(() {});
  }

  List<String> get _plataformas => <String>{
    'Todas',
    ...SimularJuegos.juegos.map((j) => j.plataforma),
  }.toList();
  Widget _AccountMenuLoggedOut(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: const [
            Icon(Icons.account_circle_outlined, color: Colors.white70),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                'No has iniciado sesión',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        const Text(
          'Inicia sesión para ver tu perfil, favoritos y compras.',
          style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 12),
        const Divider(color: Colors.white12, height: 1),
        const SizedBox(height: 10),
        FilledButton.icon(
          onPressed: () async {
            Navigator.pop(context); 
            await Navigator.pushNamed(context, LoginVista.routeName);
            if (!mounted) return;
            setState(() {}); 
          },
          icon: const Icon(Icons.login),
          label: const Text('Iniciar sesión'),
          style: FilledButton.styleFrom(
            backgroundColor: _accent,
            foregroundColor: Colors.white,
          ),
        ),
      ],
    );
  }

  Widget _AccountMenuLoggedIn(BuildContext context, PerfilUsuario perfil) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: const [
            Icon(Icons.verified_user_outlined, color: Colors.white70),
            SizedBox(width: 10),
            Expanded(
              child: Text(
                'Tu perfil',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),

        _kv('Nick', perfil.nick),
        _kv('Nombre', '${perfil.nombre} ${perfil.apellidos}'.trim()),
        _kv('Email', perfil.email),
        if ((perfil.ciudad.trim().isNotEmpty) ||
            (perfil.pais.trim().isNotEmpty))
          _kv('Ubicación', '${perfil.ciudad} ${perfil.pais}'.trim()),

        const SizedBox(height: 10),
        const Divider(color: Colors.white12, height: 1),
        const SizedBox(height: 10),

        FilledButton.icon(
          onPressed: () async {
            await FakeAuthStore.logout();
            if (!mounted) return;
            Navigator.pop(context);
            setState(() {});
          },
          icon: const Icon(Icons.logout),
          label: const Text('Cerrar sesión'),
          style: FilledButton.styleFrom(
            backgroundColor: _accent,
            foregroundColor: Colors.white,
          ),
        ),

        const SizedBox(height: 8),

        OutlinedButton.icon(
          onPressed: () async {
            Navigator.pop(context);
            await Navigator.pushNamed(context, LoginVista.routeName);
            if (!mounted) return;
            setState(() {});
          },
          icon: const Icon(Icons.switch_account),
          label: const Text('Cambiar cuenta'),
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.white,
            side: const BorderSide(color: Colors.white12),
          ),
        ),
      ],
    );
  }

  Widget _kv(String k, String v) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          SizedBox(
            width: 90,
            child: Text(
              k,
              style: const TextStyle(
                color: Colors.white54,
                fontWeight: FontWeight.w700,
                fontSize: 12,
              ),
            ),
          ),
          Expanded(
            child: Text(
              v.isEmpty ? '-' : v,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 12,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final perfil = FakeAuthStore.perfilActual;

    final juegosBase = SimularJuegos.juegos.where((j) {
      if (_plataforma == 'Todas') return true;
      return j.plataforma == _plataforma;
    }).toList();

    // SECCIONES
    final tendencias = _pickTendencias(juegosBase);
    final ofertas = _pickOfertas(juegosBase);
    final novedades = _pickNovedades(juegosBase);

    // PROMOS BANNER
    final promos = _pickPromos(juegosBase, 3);

    return Scaffold(
      backgroundColor: _bg,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(64),
        child: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: _surface,
          elevation: 0,
          titleSpacing: 16,
          title: Row(
            children: [
              // LOGO
              Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: const Color(0xFF1B2230), 
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _accent.withOpacity(0.6),
                        width: 1.1,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Padding(
                        padding: const EdgeInsets.all(6),
                        child: Image.asset(
                          'assets/images/logo.png',
                          fit: BoxFit.contain,
                          filterQuality: FilterQuality.high,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'ChipStantGaming',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 16,
                      letterSpacing: 0.3,
                    ),
                  ),
                ],
              ),

              const SizedBox(width: 18),

              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _plataformas.map((p) {
                      final selected = p == _plataforma;
                      return Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(999),
                          onTap: () => setState(() => _plataforma = p),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: selected ? _surface2 : Colors.transparent,
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(
                                color: selected
                                    ? _accent.withOpacity(0.55)
                                    : Colors.white12,
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  _iconoPlataforma(p),
                                  size: 16,
                                  color: selected ? _accent : Colors.white70,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  p,
                                  style: TextStyle(
                                    color: selected
                                        ? Colors.white
                                        : Colors.white70,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),

              const SizedBox(width: 12),

              // BUSCAR
              _RoundIconButton(
                icon: Icons.search,
                tooltip: 'Buscar',
                bg: _accent,
                fg: Colors.white,
                onTap: () => _abrirBuscador(context, juegosBase),
              ),
              const SizedBox(width: 10),

              // CARRITO
              // Carrito (real)
ValueListenableBuilder(
  valueListenable: CarritoStore.items,
  builder: (_, __, ___) {
    final count = CarritoStore.totalUnits();
    return _CartIconButton(
      surface2: _surface2,
      accent: _accent,
      count: count,
      onTap: () => Navigator.pushNamed(context, CarritoVista.routeName),
    );
  },
),
              const SizedBox(width: 10),

              

              // CUENTA
              _AccountMenuButton(
                surface: _surface,
                surface2: _surface2,
                accent: _accent,
                fg: Colors.white,
                onLogin: () async {
                  await Navigator.pushNamed(context, LoginVista.routeName);
                  setState(() {}); 
                },
                onLogout: () async {
                  await FakeAuthStore.logout();
                  setState(() {}); 
                },
              ),
            ],
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 14),
        children: [
          // SLIDER DE BANNERS
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
            child: _PromoCarousel(
              surface: _surface,
              surface2: _surface2,
              accent: _accent,
              promos: promos,
              plataforma: _plataforma,
              onOpen: (j) => Navigator.pushNamed(
                context,
                DetalleVista.routeName,
                arguments: j,
              ),
            ),
          ),

          // TENDENCIAS
          _SectionCarousel(
            title: 'Tendencias',
            subtitle: 'Lo más popular ahora',
            items: tendencias,
            surface: _surface,
            surface2: _surface2,
            accent: _accent,
            onOpen: (j) => Navigator.pushNamed(
              context,
              DetalleVista.routeName,
              arguments: j,
            ),
          ),

          // OFERTAS
          _SectionCarousel(
            title: 'Ofertas',
            subtitle: 'Descuentos para tu wishlist',
            items: ofertas,
            surface: _surface,
            surface2: _surface2,
            accent: _accent,
            badgeDiscount: true,
            onOpen: (j) => Navigator.pushNamed(
              context,
              DetalleVista.routeName,
              arguments: j,
            ),
          ),

          // NOVEDADES
          _SectionCarousel(
            title: 'Novedades',
            subtitle: 'Los últimos lanzamientos',
            items: novedades,
            surface: _surface,
            surface2: _surface2,
            accent: _accent,
            onOpen: (j) => Navigator.pushNamed(
              context,
              DetalleVista.routeName,
              arguments: j,
            ),
          ),

          _Footer(surface: _surface, surface2: _surface2, accent: _accent),

          const SizedBox(height: 18),
        ],
      ),
    );
  }

  // CUENTA
  void _sheetCuenta(BuildContext context, PerfilUsuario perfil) {
    showModalBottomSheet(
      context: context,
      backgroundColor: _surface,
      showDragHandle: true,
      builder: (_) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 6, 16, 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.person, color: Colors.white),
                title: Text(
                  '${perfil.nombre} ${perfil.apellidos}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                subtitle: Text(
                  '${perfil.nick} • ${perfil.email}',
                  style: const TextStyle(color: Colors.white70),
                ),
              ),
              const Divider(color: Colors.white12),
              ListTile(
                leading: const Icon(Icons.info_outline, color: Colors.white),
                title: const Text(
                  'Ver perfil',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () {
                  Navigator.pop(context);
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text('Tu perfil'),
                      content: Text(
                        '${perfil.nombre} ${perfil.apellidos}\n'
                        '${perfil.email}\n'
                        '${perfil.ciudad}, ${perfil.pais}\n'
                        'Nick: ${perfil.nick}\n'
                        'Plataforma: ${perfil.plataformaFavorita}\n'
                        'Género: ${perfil.generoFavorito}',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Cerrar'),
                        ),
                      ],
                    ),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.white),
                title: const Text(
                  'Cerrar sesión',
                  style: TextStyle(color: Colors.white),
                ),
                onTap: () async {
                  Navigator.pop(context);
                  await FakeAuthStore.logout();
                  setState(() {});
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // BUSCAR
  void _abrirBuscador(BuildContext context, List<Juego> base) {
    showModalBottomSheet(
      context: context,
      backgroundColor: _surface,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _BuscarSheet(
        surface: _surface,
        surface2: _surface2,
        accent: _accent,
        items: base,
        onOpen: (j) {
          Navigator.pop(context);
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => DetalleVista(juego: j)),
          );
        },
      ),
    );
  }

  // ICONOS PLATAFORMA
  IconData _iconoPlataforma(String p) {
    final s = p.toLowerCase();
    if (s.contains('pc')) return Icons.desktop_windows;
    if (s.contains('ps') || s.contains('play')) return Icons.sports_esports;
    if (s.contains('xbox')) return Icons.videogame_asset;
    if (s.contains('switch') || s.contains('nintendo')) return Icons.gamepad;
    if (s.contains('mobile')) return Icons.phone_iphone;
    return Icons.category_outlined;
  }

  // SECCIONES
  List<Juego> _pickTendencias(List<Juego> list) {
    final copy = List<Juego>.from(list);
    copy.shuffle(Random(1));
    return copy.take(min(10, copy.length)).toList();
  }

  List<Juego> _pickOfertas(List<Juego> list) {
    final copy = list
        .where((j) => j.tipo == TipoJuego.accion || j.tipo == TipoJuego.rpg)
        .toList();
    if (copy.isEmpty) return list.take(min(10, list.length)).toList();
    copy.shuffle(Random(2));
    return copy.take(min(10, copy.length)).toList();
  }

  List<Juego> _pickNovedades(List<Juego> list) {
    final copy = List<Juego>.from(list);
    copy.sort((a, b) => b.anio.compareTo(a.anio));
    return copy.take(min(10, copy.length)).toList();
  }

  List<Juego> _pickPromos(List<Juego> list, int count) {
    final copy = List<Juego>.from(list);
    if (copy.isEmpty) return [];
    copy.shuffle(Random(7));
    return copy.take(min(count, copy.length)).toList();
  }
}

// WIDGETS UI

class _RoundIconButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final Color bg;
  final Color fg;
  final VoidCallback onTap;

  const _RoundIconButton({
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
          decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
          child: Icon(icon, color: fg, size: 20),
        ),
      ),
    );
  }
}

// SLIDER DE PROMOS
class _PromoCarousel extends StatefulWidget {
  final Color surface;
  final Color surface2;
  final Color accent;
  final List<Juego> promos;
  final String plataforma;
  final void Function(Juego juego) onOpen;

  const _PromoCarousel({
    required this.surface,
    required this.surface2,
    required this.accent,
    required this.promos,
    required this.plataforma,
    required this.onOpen,
  });

  @override
  State<_PromoCarousel> createState() => _PromoCarouselState();
}

class _PromoCarouselState extends State<_PromoCarousel> {
  final PageController _page = PageController();
  int _index = 0;

  @override
  void dispose() {
    _page.dispose();
    super.dispose();
  }

  void _go(int i) {
    if (widget.promos.isEmpty) return;
    final target = i.clamp(0, widget.promos.length - 1);
    _page.animateToPage(
      target,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.promos.isEmpty) {
      return _EmptyPromo(surface: widget.surface, accent: widget.accent);
    }

    return Container(
      height: 320,
      decoration: BoxDecoration(
        color: widget.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white12),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        clipBehavior: Clip.hardEdge,
        child: Stack(
          children: [
            PageView.builder(
              controller: _page,
              itemCount: widget.promos.length,
              onPageChanged: (i) => setState(() => _index = i),
              itemBuilder: (_, i) {
                final j = widget.promos[i];
                return InkWell(
                  onTap: () => widget.onOpen(j),
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: Image.network(
                          j.imagenUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            color: widget.surface2,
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
                      const Positioned.fill(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.black54,
                                Colors.transparent,
                                Colors.black87,
                              ],
                            ),
                          ),
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.fromLTRB(18, 20, 18, 18),
                        child: Row(
                          children: [
                            Expanded(
                              child: _PromoText(
                                accent: widget.accent,
                                title: j.titulo,
                                subtitle:
                                    'Oferta destacada • ${j.plataforma} • ${tipoLabel(j.tipo)}',
                                cta: 'Ver ficha',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),

            // FLECHA IZQUIERDA
            Positioned(
              left: 12,
              top: 12,
              bottom: 12,
              child: Align(
                alignment: Alignment.centerLeft,
                child: _navBtn(
                  icon: Icons.chevron_left,
                  onTap: () => _go(_index - 1),
                  bg: widget.surface2,
                ),
              ),
            ),

            // FLECHA DERECHA
            Positioned(
              right: 12,
              top: 12,
              bottom: 12,
              child: Align(
                alignment: Alignment.centerRight,
                child: _navBtn(
                  icon: Icons.chevron_right,
                  onTap: () => _go(_index + 1),
                  bg: widget.surface2,
                ),
              ),
            ),

            Positioned(
              bottom: 10,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(widget.promos.length, (i) {
                  final active = i == _index;
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: active ? 18 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: active ? widget.accent : Colors.white38,
                      borderRadius: BorderRadius.circular(999),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _navBtn({
    required IconData icon,
    required VoidCallback onTap,
    required Color bg,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: bg.withOpacity(0.75),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white12),
        ),
        child: Icon(icon, color: Colors.white, size: 22),
      ),
    );
  }
}

class _PromoText extends StatelessWidget {
  final Color accent;
  final String title;
  final String subtitle;
  final String cta;

  const _PromoText({
    required this.accent,
    required this.title,
    required this.subtitle,
    required this.cta,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: accent.withOpacity(0.9),
            borderRadius: BorderRadius.circular(999),
          ),
          child: const Text(
            'DESTACADO',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontSize: 11,
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w900,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          subtitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: Colors.white70,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        FilledButton(
          onPressed: () {},
          style: FilledButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
          ),
          child: Text(cta, style: const TextStyle(fontWeight: FontWeight.w800)),
        ),
      ],
    );
  }
}

class _EmptyPromo extends StatelessWidget {
  final Color surface;
  final Color accent;
  const _EmptyPromo({required this.surface, required this.accent});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 320,
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white12),
      ),
      child: Center(
        child: Text(
          'Sin promos disponibles',
          style: TextStyle(color: Colors.white.withOpacity(0.8)),
        ),
      ),
    );
  }
}

// CARRUSELES POR SECCION

class _SectionCarousel extends StatefulWidget {
  final String title;
  final String subtitle;
  final List<Juego> items;

  final Color surface;
  final Color surface2;
  final Color accent;

  final bool badgeDiscount;
  final void Function(Juego juego) onOpen;

  const _SectionCarousel({
    required this.title,
    required this.subtitle,
    required this.items,
    required this.surface,
    required this.surface2,
    required this.accent,
    required this.onOpen,
    this.badgeDiscount = false,
  });

  @override
  State<_SectionCarousel> createState() => _SectionCarouselState();
}

class _SectionCarouselState extends State<_SectionCarousel> {
  final ScrollController _ctrl = ScrollController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _scrollBy(double dx) {
    if (!_ctrl.hasClients) return;
    final max = _ctrl.position.maxScrollExtent;
    final target = (_ctrl.offset + dx).clamp(0.0, max);
    _ctrl.animateTo(
      target,
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.items.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 14),
      child: Container(
        decoration: BoxDecoration(
          color: widget.surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white12),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          widget.subtitle,
                          style: const TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                  _iconNav(
                    icon: Icons.chevron_left,
                    onTap: () => _scrollBy(-420),
                  ),
                  const SizedBox(width: 8),
                  _iconNav(
                    icon: Icons.chevron_right,
                    onTap: () => _scrollBy(420),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 240,
                child: ListView.separated(
                  controller: _ctrl,
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  itemCount: widget.items.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, i) {
                    final j = widget.items[i];
                    return _StoreCard(
                      juego: j,
                      surface2: widget.surface2,
                      accent: widget.accent,
                      badgeDiscount: widget.badgeDiscount,
                      onOpen: () => widget.onOpen(j),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _iconNav({required IconData icon, required VoidCallback onTap}) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: widget.surface2,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white12),
        ),
        child: Icon(icon, color: Colors.white, size: 22),
      ),
    );
  }
}

// TARJETA CON PRECIOS
class _StoreCard extends StatelessWidget {
  final Juego juego;
  final Color surface2;
  final Color accent;
  final bool badgeDiscount;
  final VoidCallback onOpen;

  const _StoreCard({
    required this.juego,
    required this.surface2,
    required this.accent,
    required this.badgeDiscount,
    required this.onOpen,
  });

  @override
  Widget build(BuildContext context) {
    const w = 320.0;

    final discount = (juego.anio % 40) + 10;
    final basePrice = _basePriceFor(juego);
    final finalPrice = badgeDiscount
        ? _applyDiscount(basePrice, discount)
        : basePrice;

    return SizedBox(
      width: w,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onOpen,
        child: Container(
          decoration: BoxDecoration(
            color: surface2,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: Colors.white12),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Stack(
              children: [
                Positioned.fill(
                  child: Image.network(
                    juego.imagenUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: Colors.white10,
                      child: const Center(
                        child: Icon(
                          Icons.broken_image_outlined,
                          color: Colors.white70,
                          size: 44,
                        ),
                      ),
                    ),
                    loadingBuilder: (c, w, p) {
                      if (p == null) return w;
                      return const Center(child: CircularProgressIndicator());
                    },
                  ),
                ),
                const Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.center,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.black54,
                          Colors.black87,
                        ],
                      ),
                    ),
                  ),
                ),

                if (badgeDiscount)
                  Positioned(
                    left: 12,
                    top: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: accent,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '-$discount%',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),

                Positioned(
                  right: 10,
                  top: 10,
                  child: ValueListenableBuilder<Set<String>>(
                    valueListenable: FavoritosStore.favoritos,
                    builder: (_, favs, __) {
                      final isFav = favs.contains(juego.id);
                      return Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(999),
                          onTap: () => FavoritosStore.toggle(juego.id),
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.35),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white.withOpacity(0.18),
                              ),
                            ),
                            child: Icon(
                              isFav ? Icons.favorite : Icons.favorite_border,
                              color: isFav ? Colors.redAccent : Colors.white,
                              size: 20,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // texto + precio
                Positioned(
                  left: 12,
                  right: 12,
                  bottom: 12,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        juego.titulo,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Expanded(
                            child: Wrap(
                              spacing: 8,
                              runSpacing: 6,
                              children: [
                                _Pill(text: juego.plataforma),
                                _Pill(text: tipoLabel(juego.tipo)),
                                _Pill(text: juego.anio.toString()),
                              ],
                            ),
                          ),
                          const SizedBox(width: 10),
                          _PriceTag(
                            basePrice: basePrice,
                            finalPrice: finalPrice,
                            showDiscount: badgeDiscount,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  double _basePriceFor(Juego j) {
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

  double _applyDiscount(double base, int discountPercent) {
    final factor = 1.0 - (discountPercent / 100.0);
    final p = (base * factor).clamp(1.99, 79.99);
    return double.parse(p.toStringAsFixed(2));
  }
}

class _PriceTag extends StatelessWidget {
  final double basePrice;
  final double finalPrice;
  final bool showDiscount;

  const _PriceTag({
    required this.basePrice,
    required this.finalPrice,
    required this.showDiscount,
  });

  @override
  Widget build(BuildContext context) {
    final base = _fmt(basePrice);
    final fin = _fmt(finalPrice);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (showDiscount)
          Text(
            '$base €',
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
              fontWeight: FontWeight.w700,
              decoration: TextDecoration.lineThrough,
            ),
          ),
        Text(
          '$fin €',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    );
  }

  String _fmt(double v) => v.toStringAsFixed(2);
}

class _Pill extends StatelessWidget {
  final String text;
  const _Pill({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.14),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.white.withOpacity(0.18)),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

// BUSCAR

class _BuscarSheet extends StatefulWidget {
  final Color surface;
  final Color surface2;
  final Color accent;
  final List<Juego> items;
  final void Function(Juego juego) onOpen;

  const _BuscarSheet({
    required this.surface,
    required this.surface2,
    required this.accent,
    required this.items,
    required this.onOpen,
  });

  @override
  State<_BuscarSheet> createState() => _BuscarSheetState();
}

class _BuscarSheetState extends State<_BuscarSheet> {
  final _ctrl = TextEditingController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final q = _ctrl.text.trim().toLowerCase();

    final results = widget.items.where((j) {
      if (q.isEmpty) return true;
      return j.titulo.toLowerCase().contains(q) ||
          j.plataforma.toLowerCase().contains(q) ||
          tipoLabel(j.tipo).toLowerCase().contains(q) ||
          j.anio.toString().contains(q);
    }).toList();

    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 8,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _ctrl,
            autofocus: true,
            style: const TextStyle(color: Colors.white),
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: 'Buscar juegos, plataforma, género...',
              hintStyle: const TextStyle(color: Colors.white54),
              prefixIcon: const Icon(Icons.search, color: Colors.white70),
              suffixIcon: q.isEmpty
                  ? null
                  : IconButton(
                      icon: const Icon(Icons.close, color: Colors.white70),
                      onPressed: () {
                        _ctrl.clear();
                        setState(() {});
                      },
                    ),
              filled: true,
              fillColor: widget.surface2,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(color: Colors.white12),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: widget.accent.withOpacity(0.6)),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Flexible(
            child: ListView.separated(
              shrinkWrap: true,
              itemCount: results.length,
              separatorBuilder: (_, __) => const Divider(color: Colors.white12),
              itemBuilder: (_, i) {
                final j = results[i];
                return ListTile(
                  onTap: () => widget.onOpen(j),
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      j.imagenUrl,
                      width: 56,
                      height: 56,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        width: 56,
                        height: 56,
                        color: Colors.white12,
                        child: const Icon(
                          Icons.broken_image_outlined,
                          color: Colors.white70,
                        ),
                      ),
                    ),
                  ),
                  title: Text(
                    j.titulo,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  subtitle: Text(
                    '${j.plataforma} • ${tipoLabel(j.tipo)} • ${j.anio}',
                    style: const TextStyle(color: Colors.white70),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// FOOTER

class _Footer extends StatelessWidget {
  final Color surface;
  final Color surface2;
  final Color accent;

  const _Footer({
    required this.surface,
    required this.surface2,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isWide = w >= 900;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
      child: Container(
        decoration: BoxDecoration(
          color: surface,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white12),
        ),
        child: Column(
          children: [
            // NEWSLETTER
            Container(
              decoration: BoxDecoration(
                color: surface2,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(18),
                ),
                border: const Border(bottom: BorderSide(color: Colors.white12)),
              ),
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
              child: isWide
                  ? Row(
                      children: [
                        _FooterNewsletterText(accent: accent),
                        const SizedBox(width: 14),
                        Expanded(
                          child: _FooterNewsletterForm(
                            accent: accent,
                            surface: surface,
                          ),
                        ),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _FooterNewsletterText(accent: accent),
                        const SizedBox(height: 12),
                        _FooterNewsletterForm(accent: accent, surface: surface),
                      ],
                    ),
            ),

            // LINKS Y SOCIAL
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
              child: isWide
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: _FooterLinksColumn(
                            title: 'GameVault',
                            items: const [
                              ('Blog', Icons.edit_note),
                              ('Noticias', Icons.newspaper_outlined),
                              (
                                'Ofertas de la semana',
                                Icons.local_offer_outlined,
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: _FooterLinksColumn(
                            title: 'Soporte',
                            items: const [
                              ('Contacto', Icons.support_agent),
                              ('Términos y condiciones', Icons.gavel_outlined),
                              (
                                'Política de privacidad',
                                Icons.privacy_tip_outlined,
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: _FooterLinksColumn(
                            title: 'Extras',
                            items: const [
                              (
                                'Instala nuestro Bot de Discord',
                                Icons.smart_toy_outlined,
                              ),
                              ('Canjear tarjeta regalo', Icons.card_giftcard),
                              (
                                'Programa de afiliación',
                                Icons.handshake_outlined,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        _FooterSocial(surface2: surface2),
                      ],
                    )
                  : Column(
                      children: [
                        _FooterLinksColumn(
                          title: 'GameVault',
                          items: const [
                            ('Blog', Icons.edit_note),
                            ('Noticias', Icons.newspaper_outlined),
                            (
                              'Ofertas de la semana',
                              Icons.local_offer_outlined,
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        _FooterLinksColumn(
                          title: 'Soporte',
                          items: const [
                            ('Contacto', Icons.support_agent),
                            ('Términos y condiciones', Icons.gavel_outlined),
                            (
                              'Política de privacidad',
                              Icons.privacy_tip_outlined,
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        _FooterLinksColumn(
                          title: 'Extras',
                          items: const [
                            (
                              'Instala nuestro Bot de Discord',
                              Icons.smart_toy_outlined,
                            ),
                            ('Canjear tarjeta regalo', Icons.card_giftcard),
                            (
                              'Programa de afiliación',
                              Icons.handshake_outlined,
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        _FooterSocial(surface2: surface2),
                      ],
                    ),
            ),

            const Divider(color: Colors.white12, height: 1),

            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              child: Row(
                children: [
                  const Icon(
                    Icons.location_on_outlined,
                    color: Colors.white70,
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'España',
                    style: TextStyle(
                      color: Colors.white70,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Icon(Icons.language, color: Colors.white70, size: 18),
                  const SizedBox(width: 8),
                  const Text(
                    'Español',
                    style: TextStyle(
                      color: Colors.white70,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 16),
                  const Icon(
                    Icons.currency_exchange,
                    color: Colors.white70,
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'EUR',
                    style: TextStyle(
                      color: Colors.white70,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '© ${DateTime.now().year} GameVault',
                    style: const TextStyle(
                      color: Colors.white54,
                      fontWeight: FontWeight.w600,
                    ),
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

class _FooterNewsletterText extends StatelessWidget {
  final Color accent;
  const _FooterNewsletterText({required this.accent});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: accent.withOpacity(0.15),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: accent.withOpacity(0.35)),
          ),
          child: Icon(Icons.send_rounded, color: accent, size: 18),
        ),
        const SizedBox(width: 12),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '¡No te pierdas ninguna oferta o promoción!',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
              ),
            ),
            SizedBox(height: 2),
            Text(
              'Newsletters, ofertas privadas y promos de la semana.',
              style: TextStyle(
                color: Colors.white70,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _FooterNewsletterForm extends StatefulWidget {
  final Color accent;
  final Color surface;
  const _FooterNewsletterForm({required this.accent, required this.surface});

  @override
  State<_FooterNewsletterForm> createState() => _FooterNewsletterFormState();
}

class _FooterNewsletterFormState extends State<_FooterNewsletterForm> {
  final _ctrl = TextEditingController();

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _ctrl,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
            decoration: InputDecoration(
              hintText: 'Tu email',
              hintStyle: const TextStyle(color: Colors.white54),
              filled: true,
              fillColor: widget.surface,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: Colors.white12),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: widget.accent.withOpacity(0.7)),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: widget.accent,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          onPressed: () {
            final email = _ctrl.text.trim();
            if (email.isEmpty || !email.contains('@')) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Introduce un email válido.')),
              );
              return;
            }
            _ctrl.clear();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('¡Suscripción guardada! (demo)')),
            );
          },
          child: const Text(
            '¡Suscríbete!',
            style: TextStyle(fontWeight: FontWeight.w900),
          ),
        ),
      ],
    );
  }
}

class _FooterLinksColumn extends StatelessWidget {
  final String title;
  final List<(String, IconData)> items;

  const _FooterLinksColumn({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w900,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 10),
        ...items.map(
          (it) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${it.$1} (próximamente)')),
                );
              },
              child: Row(
                children: [
                  Icon(it.$2, color: Colors.white70, size: 18),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      it.$1,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _FooterSocial extends StatelessWidget {
  final Color surface2;

  const _FooterSocial({required this.surface2});

  @override
  Widget build(BuildContext context) {
    Widget chip(IconData icon, String name) {
      return Tooltip(
        message: name,
        child: InkWell(
          borderRadius: BorderRadius.circular(999),
          onTap: () {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text('$name (demo)')));
          },
          child: Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: surface2,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white12),
            ),
            child: Icon(icon, color: Colors.white70, size: 20),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Únete a nuestra comunidad',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w900,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            chip(Icons.chat_bubble_outline, 'Discord'), 
            chip(Icons.alternate_email, 'X'),
            chip(Icons.camera_alt_outlined, 'Instagram'),
            chip(Icons.facebook, 'Facebook'),
            chip(Icons.play_circle_outline, 'YouTube'),
            chip(Icons.videogame_asset, 'Twitch'),
            chip(Icons.music_note, 'TikTok'),
          ],
        ),
      ],
    );
  }
}

class _AccountMenuButton extends StatelessWidget {
  final Color surface;
  final Color surface2;
  final Color accent;
  final Color fg;
  final VoidCallback onLogin;
  final Future<void> Function() onLogout;

  const _AccountMenuButton({
    required this.surface,
    required this.surface2,
    required this.accent,
    required this.fg,
    required this.onLogin,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    final perfil = FakeAuthStore.perfilActual;

    return Tooltip(
      message: 'Cuenta',
      child: PopupMenuButton<_AccountAction>(
        tooltip: '',
        color: surface,
        elevation: 10,
        offset: const Offset(0, 48),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Colors.white12),
        ),
        onSelected: (action) async {
          switch (action) {
            case _AccountAction.login:
              onLogin();
              break;
            case _AccountAction.logout:
              await onLogout();
              break;
          }
        },
        itemBuilder: (_) {
          // NO LOGUEADO 
          if (perfil == null) {
            return [
              PopupMenuItem<_AccountAction>(
                enabled: false,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: surface2,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white12),
                      ),
                      child: const Icon(
                        Icons.account_circle_outlined,
                        color: Colors.white70,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'No has iniciado sesión',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          SizedBox(height: 3),
                          Text(
                            'Inicia sesión para ver tu perfil, favoritos y compras.',
                            style: TextStyle(
                              color: Colors.white70,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const PopupMenuDivider(height: 10),
              PopupMenuItem<_AccountAction>(
                value: _AccountAction.login,
                child: Row(
                  children: [
                    Icon(Icons.login_rounded, color: accent, size: 20),
                    const SizedBox(width: 10),
                    const Text(
                      'Iniciar sesión',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ];
          }

          // LOGUEADO 
          return [
            PopupMenuItem<_AccountAction>(
              enabled: false,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: accent.withOpacity(0.18),
                      shape: BoxShape.circle,
                      border: Border.all(color: accent.withOpacity(0.35)),
                    ),
                    child: Icon(Icons.person, color: accent, size: 18),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${perfil!.nombre} ${perfil.apellidos}'.trim(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${perfil.nick} • ${perfil.email}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const PopupMenuDivider(height: 10),

            PopupMenuItem<_AccountAction>(
              value:
                  _AccountAction.login, 
              enabled: false,
              child: InkWell(
                onTap: () {
                  Navigator.pop(context); 

                  showDialog(
                    context: context,
                    barrierColor: Colors.black.withOpacity(0.55),
                    builder: (_) => _ProfileDialog(
                      perfil: perfil!, 
                      surface: surface,
                      surface2: surface2,
                      accent: accent,
                    ),
                  );
                },
                child: const Row(
                  children: [
                    Icon(Icons.info_outline, color: Colors.white70, size: 20),
                    SizedBox(width: 10),
                    Text(
                      'Ver perfil',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const PopupMenuDivider(height: 10),
            PopupMenuItem<_AccountAction>(
              value: _AccountAction.logout,
              child: const Row(
                children: [
                  Icon(Icons.logout_rounded, color: Colors.white70, size: 20),
                  SizedBox(width: 10),
                  Text(
                    'Cerrar sesión',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
          ];
        },
        child: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: surface2,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white12),
          ),
          child: Icon(Icons.account_circle_outlined, color: fg, size: 20),
        ),
      ),
    );
  }
}

enum _AccountAction { login, logout }

class _ProfileDialog extends StatelessWidget {
  final PerfilUsuario perfil;
  final Color surface;
  final Color surface2;
  final Color accent;

  const _ProfileDialog({
    required this.perfil,
    required this.surface,
    required this.surface2,
    required this.accent,
  });

  Widget _row(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: surface2,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white12),
            ),
            child: Icon(icon, color: Colors.white70, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white54,
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value.isEmpty ? '—' : value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 420),
        decoration: BoxDecoration(
          color: surface,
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
              // HEADER
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: accent.withOpacity(0.18),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: accent.withOpacity(0.40)),
                    ),
                    child: Icon(Icons.person, color: accent, size: 22),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Tu perfil',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${perfil.nombre} ${perfil.apellidos}'.trim(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white70,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: surface2,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.white12),
                      ),
                      child: const Icon(
                        Icons.close,
                        color: Colors.white70,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),
              const Divider(color: Colors.white12, height: 1),
              const SizedBox(height: 14),

              // DATOS
              _row(Icons.mail_outline, 'Email', perfil.email),
              _row(Icons.alternate_email, 'Nick', perfil.nick),
              _row(Icons.public, 'País', perfil.pais),
              _row(Icons.location_city_outlined, 'Ciudad', perfil.ciudad),
              _row(
                Icons.videogame_asset_outlined,
                'Plataforma',
                perfil.plataformaFavorita,
              ),
              _row(Icons.local_offer_outlined, 'Género', perfil.generoFavorito),

              const SizedBox(height: 6),

              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => Navigator.pop(context),
                  style: FilledButton.styleFrom(
                    backgroundColor: accent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'Cerrar',
                    style: TextStyle(fontWeight: FontWeight.w900),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CartIconButton extends StatelessWidget {
  final Color surface2;
  final Color accent;
  final int count;
  final VoidCallback onTap;

  const _CartIconButton({
    required this.surface2,
    required this.accent,
    required this.count,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: 'Carrito',
      child: InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: onTap,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: surface2,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white12),
              ),
              child: const Icon(
                Icons.shopping_cart_outlined,
                color: Colors.white,
                size: 20,
              ),
            ),

            // BADGE
            if (count > 0)
              Positioned(
                right: -4,
                top: -4,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: accent,
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: Colors.black, width: 1),
                  ),
                  constraints: const BoxConstraints(
                    minWidth: 20,
                  ),
                  child: Text(
                    count > 99 ? '99+' : '$count',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}