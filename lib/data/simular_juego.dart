import '../modelos/juego.dart';

class SimularJuegos {
  static final List<Juego> juegos = [
    // ===================== PC =====================
    Juego(
      id: 'pc-cyberpunk-2077',
      titulo: 'Cyberpunk 2077',
      plataforma: 'PC',
      tipo: TipoJuego.accion,
      anio: 2020,
      imagenUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1091500/library_600x900.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1091500/header.jpg',
      descripcion:
          'Un RPG de mundo abierto ambientado en Night City. Customización, historia y acción.',
    ),
    Juego(
      id: 'pc-elden-ring',
      titulo: 'ELDEN RING',
      plataforma: 'PC',
      tipo: TipoJuego.rpg,
      anio: 2022,
      imagenUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1245620/library_600x900.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1245620/header.jpg',
      descripcion:
          'Aventura RPG de acción en un mundo abierto oscuro, combates desafiantes y exploración.',
    ),
    Juego(
      id: 'pc-baldurs-gate-3',
      titulo: "Baldur's Gate 3",
      plataforma: 'PC',
      tipo: TipoJuego.rpg,
      anio: 2023,
      imagenUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1086940/library_600x900.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1086940/header.jpg',
      descripcion:
          'RPG por turnos basado en D&D. Decisiones, party, narrativa y combates tácticos.',
    ),
    Juego(
      id: 'pc-hades',
      titulo: 'Hades',
      plataforma: 'PC',
      tipo: TipoJuego.indie,
      anio: 2020,
      imagenUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1145360/library_600x900.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1145360/header.jpg',
      descripcion:
          'Roguelike de acción con narrativa y builds. Sales del inframundo a base de runs.',
    ),
    Juego(
      id: 'pc-stardew-valley',
      titulo: 'Stardew Valley',
      plataforma: 'PC',
      tipo: TipoJuego.indie,
      anio: 2016,
      imagenUrl:
          'assets/images/valley.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/413150/header.jpg',
      descripcion:
          'Farming sim relajante: granja, pueblo, relaciones, cueva, pesca y progreso.',
    ),
    Juego(
      id: 'pc-cs2',
      titulo: 'Counter-Strike 2',
      plataforma: 'PC',
      tipo: TipoJuego.accion,
      anio: 2023,
      imagenUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/730/library_600x900.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/730/header.jpg',
      descripcion:
          'Shooter competitivo por equipos, precisión y estrategia. Clásico renovado.',
    ),
    Juego(
      id: 'pc-forza-horizon-5',
      titulo: 'Forza Horizon 5',
      plataforma: 'PC',
      tipo: TipoJuego.deportes,
      anio: 2021,
      imagenUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1551360/library_600x900.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1551360/header.jpg',
      descripcion:
          'Carreras arcade/sim en mundo abierto (México). Coches, eventos y exploración.',
    ),
    Juego(
      id: 'pc-civilization-vi',
      titulo: "Sid Meier's Civilization VI",
      plataforma: 'PC',
      tipo: TipoJuego.estrategia,
      anio: 2016,
      imagenUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/289070/library_600x900.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/289070/header.jpg',
      descripcion:
          'Estrategia por turnos: crea un imperio, investiga, expande, negocia o conquista.',
    ),
    Juego(
      id: 'pc-red-dead-redemption-2',
      titulo: 'Red Dead Redemption 2',
      plataforma: 'PC',
      tipo: TipoJuego.aventura,
      anio: 2019,
      imagenUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1174180/library_600x900.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1174180/header.jpg',
      descripcion:
          'Aventura narrativa en el lejano oeste. Mundo abierto y una historia brutal.',
    ),
    Juego(
      id: 'pc-battlefield-1',
      titulo: 'Battlefield 1',
      plataforma: 'PC',
      tipo: TipoJuego.accion,
      anio: 2016,
      imagenUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1238840/library_600x900.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1238840/header.jpg',
      descripcion:
          'Shooter bélico con batallas masivas y vehículos. Ambientación Primera Guerra Mundial.',
    ),

    // ===================== PS5 =====================
    // (Muchos están en Steam también → usamos Steam CDN para que carguen en web)
    Juego(
      id: 'ps5-god-of-war-ragnarok',
      titulo: 'God of War Ragnarök',
      plataforma: 'PS5',
      tipo: TipoJuego.accion,
      anio: 2022,
      imagenUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2322010/library_600x900.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2322010/header.jpg',
      descripcion:
          'Acción épica nórdica. Kratos y Atreus en un viaje decisivo hacia el Ragnarök.',
    ),
    Juego(
      id: 'ps5-helldivers-2',
      titulo: 'Helldivers 2',
      plataforma: 'PS5',
      tipo: TipoJuego.accion,
      anio: 2024,
      imagenUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/553850/library_600x900.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/553850/header.jpg',
      descripcion:
          'Coop shooter intenso. Estrategia y fuego amigo: democracia gestionada 😂',
    ),
    Juego(
      id: 'ps5-horizon-forbidden-west',
      titulo: 'Horizon Forbidden West',
      plataforma: 'PS5',
      tipo: TipoJuego.aventura,
      anio: 2022,
      imagenUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2420110/library_600x900.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2420110/header.jpg',
      descripcion:
          'Aloy explora nuevas regiones, máquinas y misterios. Mundo abierto espectacular.',
    ),
    Juego(
      id: 'ps5-the-last-of-us-part-1',
      titulo: 'The Last of Us Part I',
      plataforma: 'PS5',
      tipo: TipoJuego.aventura,
      anio: 2022,
      imagenUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1888930/library_600x900.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1888930/header.jpg',
      descripcion:
          'Remake del clásico: supervivencia, narrativa y una relación inolvidable.',
    ),
    Juego(
      id: 'ps5-spiderman-remastered',
      titulo: "Marvel's Spider-Man Remastered",
      plataforma: 'PS5',
      tipo: TipoJuego.accion,
      anio: 2020,
      imagenUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1817070/library_600x900.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1817070/header.jpg',
      descripcion:
          'Acción en mundo abierto como Spidey. Combate fluido, gadgets y balanceo top.',
    ),
    Juego(
      id: 'ps5-ghost-of-tsushima',
      titulo: 'Ghost of Tsushima Director’s Cut',
      plataforma: 'PS5',
      tipo: TipoJuego.aventura,
      anio: 2021,
      imagenUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2215430/library_600x900.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2215430/header.jpg',
      descripcion:
          'Samurái en Tsushima: exploración, combate con katana, sigilo y arte puro.',
    ),

    // ===================== Xbox =====================
    Juego(
      id: 'xbox-halo-infinite',
      titulo: 'Halo Infinite',
      plataforma: 'Xbox',
      tipo: TipoJuego.accion,
      anio: 2021,
      imagenUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1240440/library_600x900.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1240440/header.jpg',
      descripcion:
          'Master Chief regresa con campaña y multijugador. Sci-fi clásico de Xbox.',
    ),
    Juego(
      id: 'xbox-sea-of-thieves',
      titulo: 'Sea of Thieves',
      plataforma: 'Xbox',
      tipo: TipoJuego.aventura,
      anio: 2018,
      imagenUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1172620/library_600x900.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1172620/header.jpg',
      descripcion:
          'Piratas, cofres, krakens y risas con amigos. Mundo compartido y coop.',
    ),
    Juego(
      id: 'xbox-forza-motorsport',
      titulo: 'Forza Motorsport',
      plataforma: 'Xbox',
      tipo: TipoJuego.deportes,
      anio: 2023,
      imagenUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2440510/library_600x900.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2440510/header.jpg',
      descripcion:
          'Simcade de circuito: coches, reglajes y competición. Visualmente brutal.',
    ),
    Juego(
      id: 'xbox-hi-fi-rush',
      titulo: 'Hi-Fi RUSH',
      plataforma: 'Xbox',
      tipo: TipoJuego.indie,
      anio: 2023,
      imagenUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1817230/library_600x900.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1817230/header.jpg',
      descripcion:
          'Acción rítmica con estilo cartoon. Golpes al ritmo de la música.',
    ),
    Juego(
      id: 'xbox-age-of-empires-2-de',
      titulo: 'Age of Empires II: Definitive Edition',
      plataforma: 'Xbox',
      tipo: TipoJuego.estrategia,
      anio: 2019,
      imagenUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/813780/library_600x900.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/813780/header.jpg',
      descripcion:
          'RTS legendario remasterizado. Civilizaciones, campañas y competitividad.',
    ),

    // ===================== Switch =====================
    // (Nintendo no suele estar en Steam → usamos Wikipedia/Wikimedia (estable))
    Juego(
      id: 'switch-zelda-totk',
      titulo: 'Zelda: Tears of the Kingdom',
      plataforma: 'Switch',
      tipo: TipoJuego.aventura,
      anio: 2023,
      imagenUrl:
          'https://upload.wikimedia.org/wikipedia/en/f/fb/The_Legend_of_Zelda_Tears_of_the_Kingdom_cover.jpg',
      bannerUrl:
          'https://upload.wikimedia.org/wikipedia/en/f/fb/The_Legend_of_Zelda_Tears_of_the_Kingdom_cover.jpg',
      descripcion:
          'Explora Hyrule y los cielos. Nuevas habilidades y creatividad total.',
    ),
    Juego(
      id: 'switch-zelda-botw',
      titulo: 'Zelda: Breath of the Wild',
      plataforma: 'Switch',
      tipo: TipoJuego.aventura,
      anio: 2017,
      imagenUrl:
          'assets/images/breath_of_wild.jpg',
      bannerUrl:
          'https://upload.wikimedia.org/wikipedia/en/a/ab/The_Legend_of_Zelda_Breath_of_the_Wild.jpg',
      descripcion:
          'Reinventa Zelda con libertad absoluta. Exploración, física y templos.',
    ),
    Juego(
      id: 'switch-mario-odyssey',
      titulo: 'Super Mario Odyssey',
      plataforma: 'Switch',
      tipo: TipoJuego.aventura,
      anio: 2017,
      imagenUrl:
          'https://upload.wikimedia.org/wikipedia/en/8/8d/Super_Mario_Odyssey.jpg',
      bannerUrl:
          'https://upload.wikimedia.org/wikipedia/en/8/8d/Super_Mario_Odyssey.jpg',
      descripcion:
          'Plataformas 3D con mundos variados. Cappy y captura de enemigos.',
    ),
    Juego(
      id: 'switch-mario-kart-8-deluxe',
      titulo: 'Mario Kart 8 Deluxe',
      plataforma: 'Switch',
      tipo: TipoJuego.deportes,
      anio: 2017,
      imagenUrl:
          'assets/images/mario_kart.jpg',
      bannerUrl:
          'https://upload.wikimedia.org/wikipedia/en/7/7d/Mario_Kart_8_Deluxe.jpg',
      descripcion:
          'Carreras arcade y caos con items. Ideal para coop local.',
    ),
    Juego(
      id: 'switch-animal-crossing-nh',
      titulo: 'Animal Crossing: New Horizons',
      plataforma: 'Switch',
      tipo: TipoJuego.indie,
      anio: 2020,
      imagenUrl:
          'https://upload.wikimedia.org/wikipedia/en/1/1f/Animal_Crossing_New_Horizons.jpg',
      bannerUrl:
          'https://upload.wikimedia.org/wikipedia/en/1/1f/Animal_Crossing_New_Horizons.jpg',
      descripcion:
          'Vida tranquila en una isla. Decoración, colecciones y eventos.',
    ),
    Juego(
      id: 'switch-smash-ultimate',
      titulo: 'Super Smash Bros. Ultimate',
      plataforma: 'Switch',
      tipo: TipoJuego.accion,
      anio: 2018,
      imagenUrl:
          'https://upload.wikimedia.org/wikipedia/en/5/50/Super_Smash_Bros._Ultimate.jpg',
      bannerUrl:
          'https://upload.wikimedia.org/wikipedia/en/5/50/Super_Smash_Bros._Ultimate.jpg',
      descripcion:
          'Lucha party con un roster enorme. Competitivo y casual.',
    ),

    // ===================== Mobile =====================
    // (Para mobile usamos Steam cuando exista versión PC, si no Wikipedia)
    Juego(
      id: 'mobile-genshin',
      titulo: 'Genshin Impact',
      plataforma: 'Mobile',
      tipo: TipoJuego.rpg,
      anio: 2020,
      imagenUrl:
          'assets/images/impact.jpg',
      bannerUrl:
          'https://upload.wikimedia.org/wikipedia/en/5/5d/Genshin_Impact_cover.jpg',
      descripcion:
          'RPG de acción gacha en mundo abierto. Personajes, builds y exploración.',
    ),
    Juego(
      id: 'mobile-pokemon-go',
      titulo: 'Pokémon GO',
      plataforma: 'Mobile',
      tipo: TipoJuego.aventura,
      anio: 2016,
      imagenUrl:
          'assets/images/pokemon_go.jpg',
      bannerUrl:
          'https://upload.wikimedia.org/wikipedia/en/5/5b/Pok%C3%A9mon_GO_app_logo.jpg',
      descripcion:
          'Captura Pokémon en el mundo real con AR. Eventos, raids y coleccionismo.',
    ),
    Juego(
      id: 'mobile-cod-mobile',
      titulo: 'Call of Duty: Mobile',
      plataforma: 'Mobile',
      tipo: TipoJuego.accion,
      anio: 2019,
      imagenUrl:
          'assets/images/cod_mobile.jpg',
      bannerUrl:
          'https://upload.wikimedia.org/wikipedia/en/1/10/Call_of_Duty_Mobile_cover.jpg',
      descripcion:
          'Shooter competitivo en móvil con modos clásicos y battle royale.',
    ),
    Juego(
      id: 'mobile-clash-royale',
      titulo: 'Clash Royale',
      plataforma: 'Mobile',
      tipo: TipoJuego.estrategia,
      anio: 2016,
      imagenUrl:
          'assets/images/royale.jpg',
      bannerUrl:
          'https://upload.wikimedia.org/wikipedia/en/6/6b/Clash_Royale_game_logo.png',
      descripcion:
          'Cartas en tiempo real: arenas, mazos y estrategia rápida.',
    ),
    Juego(
      id: 'ps5-returnal',
      titulo: 'Returnal',
      plataforma: 'PS5',
      tipo: TipoJuego.accion,
      anio: 2021,
      imagenUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1649240/library_600x900.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1649240/header.jpg',
      descripcion:
          'Roguelike shooter con mucha tensión y narrativa sci-fi. Muy rápido y duro.',
    ),
    Juego(
      id: 'ps5-ratchet-clank-rift-apart',
      titulo: 'Ratchet & Clank: Rift Apart',
      plataforma: 'PS5',
      tipo: TipoJuego.aventura,
      anio: 2021,
      imagenUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1895880/library_600x900.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1895880/header.jpg',
      descripcion:
          'Aventura espectacular con saltos dimensionales y armas locas. Visual top.',
    ),
    Juego(
      id: 'ps5-uncharted-legacy-of-thieves',
      titulo: 'UNCHARTED: Legacy of Thieves Collection',
      plataforma: 'PS5',
      tipo: TipoJuego.aventura,
      anio: 2022,
      imagenUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1659420/library_600x900.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1659420/header.jpg',
      descripcion:
          'Nathan Drake + Chloe Frazer en dos aventuras cinematográficas.',
    ),
    Juego(
      id: 'ps5-death-stranding-directors-cut',
      titulo: "DEATH STRANDING DIRECTOR'S CUT",
      plataforma: 'PS5',
      tipo: TipoJuego.aventura,
      anio: 2021,
      imagenUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1850570/library_600x900.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1850570/header.jpg',
      descripcion:
          'Exploración, narrativa y un mundo extraño. Conecta ciudades en un viaje único.',
    ),
    Juego(
      id: 'ps5-resident-evil-4-remake',
      titulo: 'Resident Evil 4 (Remake)',
      plataforma: 'PS5',
      tipo: TipoJuego.accion,
      anio: 2023,
      imagenUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2050650/library_600x900.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/2050650/header.jpg',
      descripcion:
          'Acción/survival horror modernizado. Brutal en ritmo, combate y atmósfera.',
    ),
    Juego(
      id: 'ps5-resident-evil-village',
      titulo: 'Resident Evil Village',
      plataforma: 'PS5',
      tipo: TipoJuego.accion,
      anio: 2021,
      imagenUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1196590/library_600x900.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1196590/header.jpg',
      descripcion:
          'Horror y acción en un pueblo misterioso. Ethan se enfrenta a lo imposible.',
    ),
    Juego(
      id: 'ps5-ff7-remake-intergrade',
      titulo: 'FINAL FANTASY VII REMAKE INTERGRADE',
      plataforma: 'PS5',
      tipo: TipoJuego.rpg,
      anio: 2021,
      imagenUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1462040/library_600x900.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1462040/header.jpg',
      descripcion:
          'Acción RPG moderno con historia clásica. Combate espectacular.',
    ),
    Juego(
      id: 'ps5-stellar-blade',
      titulo: 'Stellar Blade',
      plataforma: 'PS5',
      tipo: TipoJuego.accion,
      anio: 2024,
      imagenUrl:
          'assets/images/estellar_blade.jpg',
      bannerUrl:
          'https://upload.wikimedia.org/wikipedia/en/9/9c/Stellar_Blade_cover_art.jpg',
      descripcion:
          'Acción estilizada y combates rápidos. Sci-fi y bosses potentes.',
    ),
    Juego(
      id: 'ps5-gran-turismo-7',
      titulo: 'Gran Turismo 7',
      plataforma: 'PS5',
      tipo: TipoJuego.deportes,
      anio: 2022,
      imagenUrl:
          'assets/images/gran_turismo_7.jpeg',
      bannerUrl:
          'https://upload.wikimedia.org/wikipedia/en/0/0a/Gran_Turismo_7_cover_art.jpg',
      descripcion:
          'Sim racing con cientos de coches, licencias y modos para todos.',
    ),

    // ===================== Xbox (más) =====================
    Juego(
      id: 'xbox-grounded',
      titulo: 'Grounded',
      plataforma: 'Xbox',
      tipo: TipoJuego.aventura,
      anio: 2022,
      imagenUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/962130/library_600x900.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/962130/header.jpg',
      descripcion:
          'Supervivencia cooperativa siendo diminuto en un jardín lleno de peligros.',
    ),
    Juego(
      id: 'xbox-ori-and-the-will-of-the-wisps',
      titulo: 'Ori and the Will of the Wisps',
      plataforma: 'Xbox',
      tipo: TipoJuego.aventura,
      anio: 2020,
      imagenUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1057090/library_600x900.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1057090/header.jpg',
      descripcion:
          'Metroidvania precioso, plataformas finas y música increíble.',
    ),
    Juego(
      id: 'xbox-ori-and-the-blind-forest-de',
      titulo: 'Ori and the Blind Forest: DE',
      plataforma: 'Xbox',
      tipo: TipoJuego.aventura,
      anio: 2015,
      imagenUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/387290/library_600x900.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/387290/header.jpg',
      descripcion:
          'Una aventura emocional con plataformas exigentes y arte espectacular.',
    ),
    Juego(
      id: 'xbox-microsoft-flight-simulator',
      titulo: 'Microsoft Flight Simulator',
      plataforma: 'Xbox',
      tipo: TipoJuego.estrategia,
      anio: 2020,
      imagenUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1250410/library_600x900.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1250410/header.jpg',
      descripcion:
          'Simulador de vuelo con el planeta entero. Ultra realista.',
    ),
    Juego(
      id: 'xbox-state-of-decay-2',
      titulo: 'State of Decay 2',
      plataforma: 'Xbox',
      tipo: TipoJuego.accion,
      anio: 2018,
      imagenUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/495420/library_600x900.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/495420/header.jpg',
      descripcion:
          'Supervivencia zombi con gestión de base y coop. Loot, comunidad y tensión.',
    ),
    Juego(
      id: 'xbox-psychonauts-2',
      titulo: 'Psychonauts 2',
      plataforma: 'Xbox',
      tipo: TipoJuego.aventura,
      anio: 2021,
      imagenUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/607080/library_600x900.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/607080/header.jpg',
      descripcion:
          'Plataformas con humor y creatividad. Un viaje por la mente.',
    ),
    Juego(
      id: 'xbox-pentiment',
      titulo: 'Pentiment',
      plataforma: 'Xbox',
      tipo: TipoJuego.indie,
      anio: 2022,
      imagenUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1205520/library_600x900.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1205520/header.jpg',
      descripcion:
          'Aventura narrativa estilo manuscrito medieval. Decisiones y misterio.',
    ),
    Juego(
      id: 'xbox-deathloop',
      titulo: 'DEATHLOOP',
      plataforma: 'Xbox',
      tipo: TipoJuego.accion,
      anio: 2021,
      imagenUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1252330/library_600x900.jpg',
      bannerUrl:
          'https://shared.akamai.steamstatic.com/store_item_assets/steam/apps/1252330/header.jpg',
      descripcion:
          'Acción y sigilo en bucle temporal. Diseña tu ruta perfecta.',
    ),

    // ===================== Switch (más) =====================
    Juego(
      id: 'switch-metroid-dread',
      titulo: 'Metroid Dread',
      plataforma: 'Switch',
      tipo: TipoJuego.accion,
      anio: 2021,
      imagenUrl:
          'assets/images/metroit.jpg',
      bannerUrl:
          'https://upload.wikimedia.org/wikipedia/en/0/06/Metroid_Dread.jpg',
      descripcion:
          'Metroidvania tenso con persecuciones E.M.M.I. y acción muy pulida.',
    ),
    Juego(
      id: 'switch-luigis-mansion-3',
      titulo: "Luigi's Mansion 3",
      plataforma: 'Switch',
      tipo: TipoJuego.aventura,
      anio: 2019,
      imagenUrl:
          'assets/images/luigi_mansion.jpg',
      bannerUrl:
          'https://upload.wikimedia.org/wikipedia/en/4/44/Luigi%27s_Mansion_3.jpg',
      descripcion:
          'Aventura con puzles en un hotel encantado. Coop muy divertido.',
    ),
    Juego(
      id: 'switch-splatoon-3',
      titulo: 'Splatoon 3',
      plataforma: 'Switch',
      tipo: TipoJuego.accion,
      anio: 2022,
      imagenUrl:
          'assets/images/splatoon.jpg',
      bannerUrl:
          'https://upload.wikimedia.org/wikipedia/en/3/37/Splatoon_3_cover_art.jpg',
      descripcion:
          'Shooter de tinta frenético. Modos competitivos y estética única.',
    ),
    Juego(
      id: 'switch-fire-emblem-three-houses',
      titulo: 'Fire Emblem: Three Houses',
      plataforma: 'Switch',
      tipo: TipoJuego.estrategia,
      anio: 2019,
      imagenUrl:
          'assets/images/fire_emblem.jpg',
      bannerUrl:
          'https://upload.wikimedia.org/wikipedia/en/3/32/Fire_Emblem_Three_Houses.jpg',
      descripcion:
          'Estrategia por turnos con historia y gestión de academia.',
    ),
    Juego(
      id: 'switch-xenoblade-chronicles-3',
      titulo: 'Xenoblade Chronicles 3',
      plataforma: 'Switch',
      tipo: TipoJuego.rpg,
      anio: 2022,
      imagenUrl:
          'assets/images/xenoblade.jpg',
      bannerUrl:
          'https://upload.wikimedia.org/wikipedia/en/7/7a/Xenoblade_Chronicles_3_boxart.jpg',
      descripcion:
          'JRPG enorme con mundo épico, party y narrativa muy potente.',
    ),
    Juego(
      id: 'switch-pokemon-legends-arceus',
      titulo: 'Pokémon Legends: Arceus',
      plataforma: 'Switch',
      tipo: TipoJuego.rpg,
      anio: 2022,
      imagenUrl:
          'assets/images/arceus.jpg',
      bannerUrl:
          'https://upload.wikimedia.org/wikipedia/en/6/6c/Pok%C3%A9mon_Legends_Arceus_cover.jpg',
      descripcion:
          'Pokémon con exploración más libre y captura en tiempo real.',
    ),
    Juego(
      id: 'switch-super-mario-wonder',
      titulo: 'Super Mario Bros. Wonder',
      plataforma: 'Switch',
      tipo: TipoJuego.aventura,
      anio: 2023,
      imagenUrl:
          'assets/images/bros_wonder.jpg',
      bannerUrl:
          'https://upload.wikimedia.org/wikipedia/en/3/3b/Super_Mario_Bros._Wonder_box_art.jpg',
      descripcion:
          'Plataformas 2D renovado con fases locas y transformaciones.',
    ),
    Juego(
      id: 'switch-super-mario-3d-world-bowsers-fury',
      titulo: "Super Mario 3D World + Bowser's Fury",
      plataforma: 'Switch',
      tipo: TipoJuego.aventura,
      anio: 2021,
      imagenUrl:
          'assets/images/mario_3d.jpg',
      bannerUrl:
          'https://upload.wikimedia.org/wikipedia/en/9/9a/Super_Mario_3D_World_%2B_Bowser%27s_Fury.jpg',
      descripcion:
          'Pack de plataformas 3D con expansión Bowser’s Fury.',
    ),

    // ===================== Mobile (más) =====================
    Juego(
      id: 'mobile-brawl-stars',
      titulo: 'Brawl Stars',
      plataforma: 'Mobile',
      tipo: TipoJuego.accion,
      anio: 2018,
      imagenUrl:
          'assets/images/brawl.jpg',
      bannerUrl:
          'https://upload.wikimedia.org/wikipedia/en/6/6a/Brawl_Stars.png',
      descripcion:
          'Acción rápida en partidas cortas. Brawlers, modos y competitividad.',
    ),
    Juego(
      id: 'mobile-honkai-star-rail',
      titulo: 'Honkai: Star Rail',
      plataforma: 'Mobile',
      tipo: TipoJuego.rpg,
      anio: 2023,
      imagenUrl:
          'assets/images/honkai.jpg',
      bannerUrl:
          'https://upload.wikimedia.org/wikipedia/en/5/5a/Honkai_Star_Rail.png',
      descripcion:
          'RPG por turnos gacha con historia sci-fi y personajes top.',
    ),
    Juego(
      id: 'mobile-monument-valley',
      titulo: 'Monument Valley',
      plataforma: 'Mobile',
      tipo: TipoJuego.indie,
      anio: 2014,
      imagenUrl:
          'assets/images/valley.jpg',
      bannerUrl:
          'https://upload.wikimedia.org/wikipedia/en/3/3b/Monument_Valley_cover.png',
      descripcion:
          'Puzles con ilusiones ópticas. Minimalista y precioso.',
    ),
    Juego(
      id: 'mobile-rocket-league-sideswipe',
      titulo: 'Rocket League Sideswipe',
      plataforma: 'Mobile',
      tipo: TipoJuego.deportes,
      anio: 2021,
      imagenUrl:
          'assets/images/rocket_league.jpg',
      bannerUrl:
          'https://upload.wikimedia.org/wikipedia/en/2/2d/Rocket_League_Sideswipe.jpg',
      descripcion:
          'Rocket League en 2D: partidos rápidos, mecánicas y ranked.',
    ),
    Juego(
      id: 'mobile-clash-of-clans',
      titulo: 'Clash of Clans',
      plataforma: 'Mobile',
      tipo: TipoJuego.estrategia,
      anio: 2012,
      imagenUrl:
          'assets/images/clash.jpg',
      bannerUrl:
          'https://upload.wikimedia.org/wikipedia/en/5/5e/Clash_of_Clans_Logo.png',
      descripcion:
          'Construye aldea, ataca y sube trofeos. Clanes y guerras.',
    ),
    Juego(
      id: 'mobile-roblox',
      titulo: 'Roblox',
      plataforma: 'Mobile',
      tipo: TipoJuego.aventura,
      anio: 2006,
      imagenUrl:
          'https://upload.wikimedia.org/wikipedia/commons/7/7e/Roblox_Logo_2022.jpg',
      bannerUrl:
          'https://upload.wikimedia.org/wikipedia/commons/7/7e/Roblox_Logo_2022.jpg',
      descripcion:
          'Plataforma de experiencias creadas por usuarios. Miles de juegos dentro.',
    ),
    Juego(
      id: 'mobile-among-us',
      titulo: 'Among Us',
      plataforma: 'Mobile',
      tipo: TipoJuego.indie,
      anio: 2018,
      imagenUrl:
          'https://upload.wikimedia.org/wikipedia/en/9/9a/Among_Us_cover_art.jpg',
      bannerUrl:
          'https://upload.wikimedia.org/wikipedia/en/9/9a/Among_Us_cover_art.jpg',
      descripcion:
          'Deducción social: tripulación vs impostor. Ideal con amigos.',
    ),
    Juego(
      id: 'mobile-subway-surfers',
      titulo: 'Subway Surfers',
      plataforma: 'Mobile',
      tipo: TipoJuego.deportes,
      anio: 2012,
      imagenUrl:
          'assets/images/subway.jpg',
      bannerUrl:
          'https://upload.wikimedia.org/wikipedia/en/0/0f/Subway_Surfers_app_logo.png',
      descripcion:
          'Endless runner clásico. Skins, tablas y récords.',
    ),
  ];
}
