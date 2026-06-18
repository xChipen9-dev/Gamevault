enum TipoJuego { accion, aventura, rpg, deportes, estrategia, indie }

String tipoLabel(TipoJuego t) {
  switch (t) {
    case TipoJuego.accion:
      return 'Acción';
    case TipoJuego.aventura:
      return 'Aventura';
    case TipoJuego.rpg:
      return 'RPG';
    case TipoJuego.deportes:
      return 'Deportes';
    case TipoJuego.estrategia:
      return 'Estrategia';
    case TipoJuego.indie:
      return 'Indie';
  }
}

class Juego {
  final String id;
  final String titulo;
  final String plataforma;
  final TipoJuego tipo;
  final int anio;

  final String imagenUrl;

  final String bannerUrl;

  final String descripcion;

  const Juego({
    required this.id,
    required this.titulo,
    required this.plataforma,
    required this.tipo,
    required this.anio,
    required this.imagenUrl,
    required this.bannerUrl,
    this.descripcion = '',
  });
}
