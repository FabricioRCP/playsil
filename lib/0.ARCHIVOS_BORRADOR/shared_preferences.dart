// import 'package:shared_preferences/shared_preferences.dart';

// class LocalStorageService {
//   // static late SharedPreferences prefs;

//   // static Future<void> initPrefs() async {
//   //   prefs = await SharedPreferences.getInstance();
//   // }

//   static const _keyMonedas = 'monedas';
//   static const _keyVidas = 'vidas';
//   static const _keyPartidasJugadas = 'partidas_jugadas';
//   static const _keyPartidasGanadas = 'partidas_ganadas';

//   /// Guarda monedas
//   Future<void> guardarMonedas(int monedas) async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setInt(_keyMonedas, monedas);
//   }

//   /// Obtiene monedas
//   Future<int> obtenerMonedas() async {
//     final prefs = await SharedPreferences.getInstance();
//     return prefs.getInt(_keyMonedas) ?? 0;
//   }

//   /// Guarda vidas
//   Future<void> guardarVidas(int vidas) async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setInt(_keyVidas, vidas);
//   }

//   /// Obtiene vidas
//   Future<int> obtenerVidas() async {
//     final prefs = await SharedPreferences.getInstance();
//     return prefs.getInt(_keyVidas) ?? 5; // Empieza con 5 por defecto
//   }

//   /// Guarda partidas jugadas
//   Future<void> guardarPartidasJugadas(int cantidad) async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setInt(_keyPartidasJugadas, cantidad);
//   }

//   /// Obtiene partidas jugadas
//   Future<int> obtenerPartidasJugadas() async {
//     final prefs = await SharedPreferences.getInstance();
//     return prefs.getInt(_keyPartidasJugadas) ?? 0;
//   }

//   /// Guarda partidas ganadas
//   Future<void> guardarPartidasGanadas(int cantidad) async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setInt(_keyPartidasGanadas, cantidad);
//   }

//   /// Obtiene partidas ganadas
//   Future<int> obtenerPartidasGanadas() async {
//     final prefs = await SharedPreferences.getInstance();
//     return prefs.getInt(_keyPartidasGanadas) ?? 0;
//   }

//   /// Resetea todo (opcional)
//   Future<void> resetearDatos() async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.remove(_keyMonedas);
//     await prefs.remove(_keyVidas);
//     await prefs.remove(_keyPartidasJugadas);
//     await prefs.remove(_keyPartidasGanadas);
//   }
// }
