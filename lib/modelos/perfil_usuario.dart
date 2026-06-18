class PerfilUsuario {
  final String nombre;
  final String apellidos;
  final String email;

  final String telefono;
  final int edad;
  final String pais;
  final String ciudad;
  final String nick;
  final String plataformaFavorita;
  final String generoFavorito;

  const PerfilUsuario({
 
    required this.email,

    this.nombre = '',
    this.apellidos = '',
    this.telefono = '',
    this.edad = 0,
    this.pais = '',
    this.ciudad = '',
    this.nick = '',
    this.plataformaFavorita = 'PC',
    this.generoFavorito = 'Acción',
  });

  Map<String, dynamic> toMap() => {
        'nombre': nombre,
        'apellidos': apellidos,
        'email': email,
        'telefono': telefono,
        'edad': edad,
        'pais': pais,
        'ciudad': ciudad,
        'nick': nick,
        'plataformaFavorita': plataformaFavorita,
        'generoFavorito': generoFavorito,
      };

  static PerfilUsuario fromMap(Map<String, dynamic> m) => PerfilUsuario(
        email: (m['email'] ?? '').toString(),
        nombre: (m['nombre'] ?? '').toString(),
        apellidos: (m['apellidos'] ?? '').toString(),
        telefono: (m['telefono'] ?? '').toString(),
        edad: int.tryParse((m['edad'] ?? '0').toString()) ?? 0,
        pais: (m['pais'] ?? '').toString(),
        ciudad: (m['ciudad'] ?? '').toString(),
        nick: (m['nick'] ?? '').toString(),
        plataformaFavorita: (m['plataformaFavorita'] ?? 'PC').toString(),
        generoFavorito: (m['generoFavorito'] ?? 'Acción').toString(),
      );
}
