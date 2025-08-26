import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../1.CONFIG/Core/utils/shared/shared_preferences.dart';

class PartidasJugadasCubit extends Cubit<int> {
  PartidasJugadasCubit() : super(_loadPartidas());

  /// Carga las partidas jugadas guardadas o devuelve 0 por defecto.
  static int _loadPartidas() {
    return LocalStorageService.prefs.getInt('partidas_jugadas') ?? 0;
  }

  /// Guarda el valor actual de partidas jugadas
  void _savePartidas(int cantidad) {
    LocalStorageService.prefs.setInt('partidas_jugadas', cantidad);
  }

  /// Incrementa en exactamente 1
  void incrementar() {
    final nuevoValor = state + 1;
    emit(nuevoValor);
    _savePartidas(nuevoValor);
  }

  /// Reinicia partidas jugadas a cero
  void reset() {
    emit(0);
    _savePartidas(0);
  }
}
