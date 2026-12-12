class Carta {
  final String imagen;
  bool bocaArriba = false;
  bool emparejada = false;

  Carta(this.imagen);

  static List<Carta> cartas = [
  Carta('assets/images/classroom.png'),
  Carta('assets/images/instagram.png'),
  Carta('assets/images/linkedin.png'),
  Carta('assets/images/spotify.png'),
  Carta('assets/images/whatsapp.png'),
  Carta('assets/images/antigravity.png'),
  Carta('assets/images/chrome.png'),
  Carta('assets/images/claude.png'),
  Carta('assets/images/google.png'),
  Carta('assets/images/infojobs.png'),
];
}
