import 'package:flutter/material.dart';
import '../data/fake_auth.dart';
import '../modelos/perfil_usuario.dart';
import 'registro.dart';

class LoginVista extends StatefulWidget {
  static const routeName = '/login';
  const LoginVista({super.key});

  @override
  State<LoginVista> createState() => _LoginVistaState();
}

class _LoginVistaState extends State<LoginVista>
    with SingleTickerProviderStateMixin {

  static const _bg = Color(0xFF0F1115);
  static const _surface = Color(0xFF151A22);
  static const _surface2 = Color(0xFF1B2230);
  static const _accent = Color(0xFFFF6A00);

  late final TabController _tabs;

  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  bool _obscure = true;
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: 2, vsync: this);

    _emailCtrl.text = 'demo@gamevault.com';
    _passCtrl.text = '1234';
  }

  @override
  void dispose() {
    _tabs.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Future<void> _doLogin() async {
    if (_loading) return;

    final email = _emailCtrl.text.trim();
    final pass = _passCtrl.text.trim();

    if (email.isEmpty || !email.contains('@')) {
      _toast('Introduce un email válido');
      return;
    }
    if (pass.isEmpty || pass.length < 3) {
      _toast('La contraseña es demasiado corta');
      return;
    }

    setState(() => _loading = true);

    try {
      await FakeAuthStore.login(
  email: email,
  password: pass,
);


      if (!mounted) return;
      Navigator.pop(context); 
      _toast('¡Sesión iniciada!');
    } catch (_) {
      _toast('No se pudo iniciar sesión');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _toast(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isWide = w >= 900;

    return Scaffold(
      backgroundColor: _bg,
      body: Stack(
        children: [
          Positioned(
            top: -120,
            right: -120,
            child: Container(
              width: 320,
              height: 320,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _accent.withOpacity(0.12),
              ),
            ),
          ),
          Positioned(
            bottom: -160,
            left: -140,
            child: Container(
              width: 420,
              height: 420,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.05),
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
              child: Column(
                children: [
                  Row(
                    children: [
                      _IconCircleButton(
                        icon: Icons.arrow_back,
                        tooltip: 'Volver',
                        bg: _surface2,
                        fg: Colors.white,
                        onTap: () => Navigator.pop(context),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'ChipStantGaming',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          fontSize: 16,
                          letterSpacing: 0.2,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: _surface2,
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(color: Colors.white12),
                        ),
                        child: const Row(
                          children: [
                            Icon(
                              Icons.lock_outline,
                              color: Colors.white70,
                              size: 16,
                            ),
                            SizedBox(width: 8),
                            Text(
                              'Acceso seguro',
                              style: TextStyle(
                                color: Colors.white70,
                                fontWeight: FontWeight.w700,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  Expanded(
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 980),
                        child: isWide
                            ? Row(
                                children: [
                                  const Expanded(child: _LeftMarketingCard()),
                                  const SizedBox(width: 16),
                                  SizedBox(width: 420, child: _AuthCard()),
                                ],
                              )
                            : SizedBox(width: 520, child: _AuthCard()),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _AuthCard() {
    return Container(
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.35),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // HEADER
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // LOGO 
                Container(
                  width: 130, 
                  height: 130,
                  decoration: BoxDecoration(
                    color: _surface2,
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(
                      color: _accent.withOpacity(0.65),
                      width: 1.2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.35),
                        blurRadius: 18,
                        offset: const Offset(0, 10),
                      ),
                      BoxShadow(
                        color: _accent.withOpacity(0.18),
                        blurRadius: 18,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(26),
                    child: Padding(
                      padding: const EdgeInsets.all(
                        10,
                      ), 
                      child: Image.asset(
                        'assets/images/logo.png',
                        fit: BoxFit.contain,
                        filterQuality: FilterQuality.high,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 18), 
                // NOMBRE WEB
                const Text(
                  'ChipStantGaming',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 18,
                    letterSpacing: 0.4,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),
            Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: _accent,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(Icons.bolt, color: Colors.white),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Bienvenido',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          fontSize: 18,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Accede para guardar favoritos y ofertas.',
                        style: TextStyle(
                          color: Colors.white70,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            // TABS
            Container(
              decoration: BoxDecoration(
                color: _surface2,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.white12),
              ),
              child: TabBar(
                controller: _tabs,
                dividerColor: Colors.transparent,
                labelColor: Colors.white,
                unselectedLabelColor: Colors.white70,

                indicatorSize: TabBarIndicatorSize.tab,

                indicatorPadding: const EdgeInsets.symmetric(
                  horizontal: 4,
                  vertical: 6,
                ),

                indicator: BoxDecoration(
                  color: _accent.withOpacity(0.22),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: _accent.withOpacity(0.45)),
                ),
                tabs: const [
                  Tab(text: 'Iniciar sesión'),
                  Tab(text: 'Registro'),
                ],
              ),
            ),

            const SizedBox(height: 14),

            SizedBox(
              height: 320,
              child: TabBarView(
                controller: _tabs,
                children: [
                  // LOGIN
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _GVTextField(
                        controller: _emailCtrl,
                        label: 'Email',
                        icon: Icons.mail_outline,
                        surface2: _surface2,
                        accent: _accent,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 12),
                      _GVTextField(
                        controller: _passCtrl,
                        label: 'Contraseña',
                        icon: Icons.key_outlined,
                        surface2: _surface2,
                        accent: _accent,
                        obscureText: _obscure,
                        suffix: IconButton(
                          onPressed: () => setState(() => _obscure = !_obscure),
                          icon: Icon(
                            _obscure
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            color: Colors.white70,
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      _PrimaryButton(
                        accent: _accent,
                        loading: _loading,
                        text: 'Entrar',
                        onTap: _doLogin,
                      ),
                      const SizedBox(height: 10),
                      TextButton(
                        onPressed: () => _toast('Recuperación (próximamente)'),
                        child: const Text(
                          '¿Has olvidado tu contraseña?',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                      const SizedBox(height: 6),
                    ],
                  ),

                  // REGISTRO
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 2),
                      _InfoBox(surface2: _surface2, accent: _accent),
                      const SizedBox(height: 12),

                      _PrimaryButton(
                        accent: _accent,
                        loading: false,
                        text: 'Crear cuenta',
                        onTap: () => Navigator.pushNamed(
                          context,
                          RegistroVista.routeName,
                        ),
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

// WIDGETS

class _GVTextField extends StatelessWidget {
  final TextEditingController controller;
  final String label;
  final IconData icon;
  final Color surface2;
  final Color accent;
  final TextInputType? keyboardType;
  final bool obscureText;
  final Widget? suffix;

  const _GVTextField({
    required this.controller,
    required this.label,
    required this.icon,
    required this.surface2,
    required this.accent,
    this.keyboardType,
    this.obscureText = false,
    this.suffix,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(
          color: Colors.white70,
          fontWeight: FontWeight.w700,
        ),
        prefixIcon: Icon(icon, color: Colors.white70),
        suffixIcon: suffix,
        filled: true,
        fillColor: surface2,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.white12),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: accent.withOpacity(0.7), width: 1.2),
        ),
      ),
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  final Color accent;
  final bool loading;
  final String text;
  final VoidCallback onTap;

  const _PrimaryButton({
    required this.accent,
    required this.loading,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: loading ? null : onTap,
      style: FilledButton.styleFrom(
        backgroundColor: accent,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      child: loading
          ? const SizedBox(
              height: 18,
              width: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Text(text, style: const TextStyle(fontWeight: FontWeight.w900)),
    );
  }
}

class _SecondaryButton extends StatelessWidget {
  final Color surface2;
  final String text;
  final VoidCallback onTap;

  const _SecondaryButton({
    required this.surface2,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onTap,
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.white,
        side: const BorderSide(color: Colors.white12),
        backgroundColor: surface2,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.w900)),
    );
  }
}

class _InfoBox extends StatelessWidget {
  final Color surface2;
  final Color accent;

  const _InfoBox({required this.surface2, required this.accent});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: BoxDecoration(
        color: surface2,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white12),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: accent.withOpacity(0.16),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: accent.withOpacity(0.30)),
            ),
            child: Icon(Icons.person_add_alt_1, color: accent, size: 18),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              'Crea una cuenta para guardar favoritos, recibir ofertas y personalizar tu tienda.',
              style: TextStyle(
                color: Colors.white70,
                fontWeight: FontWeight.w700,
                height: 1.2,
              ),
            ),
          ),
        ],
      ),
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

// TARJETA

class _LeftMarketingCard extends StatelessWidget {
  static const _surface = Color(0xFF151A22);
  static const _surface2 = Color(0xFF1B2230);
  static const _accent = Color(0xFFFF6A00);

  const _LeftMarketingCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 480,
      decoration: BoxDecoration(
        color: _surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white12),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: _accent.withOpacity(0.18),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: _accent.withOpacity(0.35)),
              ),
              child: const Text(
                'GAMEVAULT ACCESS',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 12,
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Tu cuenta, tu tienda.',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w900,
                fontSize: 28,
                height: 1.05,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Guarda favoritos, descubre ofertas personalizadas y mantén tu perfil siempre listo.',
              style: TextStyle(
                color: Colors.white70,
                fontWeight: FontWeight.w600,
                fontSize: 14,
                height: 1.3,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: Image.asset(
                        'assets/images/auth_login.jpg',
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          color: _surface2,
                          child: const Center(
                            child: Icon(
                              Icons.broken_image_outlined,
                              color: Colors.white54,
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
                              Color(0xAA000000),
                              Color(0x22000000),
                              Color(0xCC000000),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
