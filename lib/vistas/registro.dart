import 'package:flutter/material.dart';
import '../data/fake_auth.dart';
import '../modelos/perfil_usuario.dart';



class RegistroVista extends StatefulWidget {
  static const routeName = '/registro';
  const RegistroVista({super.key});

  @override
  State<RegistroVista> createState() => _RegistroVistaState();
}

class _RegistroVistaState extends State<RegistroVista> {
  static const _bg = Color(0xFF0F1115);
  static const _surface = Color(0xFF151A22);
  static const _surface2 = Color(0xFF1B2230);
  static const _accent = Color(0xFFFF6A00);

  final _nombre = TextEditingController();
  final _apellidos = TextEditingController();
  final _nick = TextEditingController();
  final _email = TextEditingController();
  final _pass = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _nombre.dispose();
    _apellidos.dispose();
    _nick.dispose();
    _email.dispose();
    _pass.dispose();
    super.dispose();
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
      body: SafeArea(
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
                    'Crear cuenta',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 16,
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
                              const Expanded(child: _RegInfoCard()),
                              const SizedBox(width: 16),
                              SizedBox(width: 460, child: _FormCard()),
                            ],
                          )
                        : SizedBox(width: 520, child: _FormCard()),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _FormCard() {
  return Container(
    decoration: BoxDecoration(
      color: _surface,
      borderRadius: BorderRadius.circular(18),
      border: Border.all(color: Colors.white12),
    ),
    child: Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
      child: Column(
        children: [
          // LOGO
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 130, 
                height: 130,
                decoration: BoxDecoration(
                  color: _surface2, 
                  borderRadius: BorderRadius.circular(26),
                  border: Border.all(
                    color: _accent.withOpacity(0.65),
                    width: 1.4,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.35),
                      blurRadius: 22,
                      offset: const Offset(0, 12),
                    ),
                    BoxShadow(
                      color: _accent.withOpacity(0.22),
                      blurRadius: 22,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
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
              const SizedBox(height: 16), 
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

          const SizedBox(height: 22),

          // HEADER REGISTRO
          Align(
            alignment: Alignment.centerLeft,
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: _accent,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(Icons.person_add_alt_1, color: Colors.white),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Registro',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          fontSize: 18,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Crea tu perfil en segundos.',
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
          ),

          const SizedBox(height: 14),

          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _GVTextField(
                    controller: _nombre,
                    label: 'Nombre',
                    icon: Icons.badge_outlined,
                    surface2: _surface2,
                    accent: _accent,
                  ),
                  const SizedBox(height: 12),
                  _GVTextField(
                    controller: _apellidos,
                    label: 'Apellidos',
                    icon: Icons.badge_outlined,
                    surface2: _surface2,
                    accent: _accent,
                  ),
                  const SizedBox(height: 12),
                  _GVTextField(
                    controller: _nick,
                    label: 'Nick',
                    icon: Icons.alternate_email,
                    surface2: _surface2,
                    accent: _accent,
                  ),
                  const SizedBox(height: 12),
                  _GVTextField(
                    controller: _email,
                    label: 'Email',
                    icon: Icons.mail_outline,
                    surface2: _surface2,
                    accent: _accent,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 12),
                  _GVTextField(
                    controller: _pass,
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

                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () async {
  final nombre = _nombre.text.trim();
  final apellidos = _apellidos.text.trim();
  final nick = _nick.text.trim();
  final email = _email.text.trim();
  final pass = _pass.text.trim();

  if (nombre.isEmpty || apellidos.isEmpty || nick.isEmpty) {
    _toast('Completa nombre, apellidos y nick');
    return;
  }
  if (email.isEmpty || !email.contains('@')) {
    _toast('Introduce un email válido');
    return;
  }
  if (pass.length < 3) {
    _toast('La contraseña es demasiado corta');
    return;
  }

  final perfil = PerfilUsuario(
    nombre: nombre,
    apellidos: apellidos,
    email: email,
    telefono: '',              
    edad: 0,                   
    pais: '',                  
    ciudad: '',                
    nick: nick,
    plataformaFavorita: '',    
    generoFavorito: '',        
  );

  try {
    await FakeAuthStore.register(
      perfil: perfil,
      password: pass,
    );

    if (!mounted) return;

    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Cuenta creada e iniciada ✅')),
    );
  } catch (e) {
    _toast(e.toString().replaceFirst('Exception: ', ''));
  }
},


                      style: FilledButton.styleFrom(
                        backgroundColor: _accent,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: const Text(
                        'Crear cuenta',
                        style: TextStyle(fontWeight: FontWeight.w900),
                      ),
                    ),
                  ),

                  const SizedBox(height: 6),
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

class _RegInfoCard extends StatelessWidget {
  static const _surface = Color(0xFF151A22);
  static const _surface2 = Color(0xFF1B2230);

  const _RegInfoCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 520,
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
            const Text(
              'Ventajas de tener cuenta',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w900,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 10),
            const _Bullet(text: 'Favoritos sincronizados', icon: Icons.favorite_border),
            const _Bullet(text: 'Ofertas personalizadas', icon: Icons.local_offer_outlined),
            const _Bullet(text: 'Perfil editable y seguro', icon: Icons.shield_outlined),
            const SizedBox(height: 14),

            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: _surface2,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: Colors.white12),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: Image.asset(
                          'assets/images/auth_register.jpg',
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            color: _surface2,
                            child: const Center(
                              child: Icon(Icons.broken_image_outlined, color: Colors.white38, size: 60),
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
                    
                    ],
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

class _Bullet extends StatelessWidget {
  final String text;
  final IconData icon;
  const _Bullet({required this.text, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(icon, color: Colors.white70, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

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
        labelStyle: const TextStyle(color: Colors.white70, fontWeight: FontWeight.w700),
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
