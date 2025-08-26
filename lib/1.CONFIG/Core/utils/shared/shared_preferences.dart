import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  // static const _keyMonedas = 'monedas';
  // static const _keyVidas = 'vidas';
  // static const _keyTokens = 'tokens';
  // static const _keyPartidasJugadas = 'partidas_jugadas';
  // static const _keyPartidasGanadas = 'partidas_ganadas';
  // static const _keyPuntajeMaximo = 'puntaje_maximo';
  // static const _keyTotalRespuestasCorrectas = 'total_respuestas_correctas';
  // static const _keyTotalRespuestasIncorrectas = 'total_respuestas_incorrectas';
  // static const _keyTotalPreguntas = 'total_preguntas';

  static late SharedPreferences prefs;

  static Future<void> initPrefs() async {
    prefs = await SharedPreferences.getInstance();
  }
}
