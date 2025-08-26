import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../1.CONFIG/Core/utils/shared/shared_preferences.dart';

class PuntajeMaximoCubit extends Cubit<int> {
  PuntajeMaximoCubit() : super(_loadPuntaje());

  /// Carga el puntaje máximo guardado o devuelve 0 por defecto.
  static int _loadPuntaje() {
    return LocalStorageService.prefs.getInt('puntaje_maximo') ?? 0;
  }

  /// Guarda el puntaje máximo
  void _savePuntaje(int puntaje) {
    LocalStorageService.prefs.setInt('puntaje_maximo', puntaje);
  }

  /// Intenta actualizar el puntaje máximo solo si es mayor
  void actualizarSiEsMayor(int nuevoPuntaje) {
    if (nuevoPuntaje > state) {
      emit(nuevoPuntaje);
      _savePuntaje(nuevoPuntaje);
    }
  }

  /// Reinicia el puntaje máximo a cero
  void reset() {
    emit(0);
    _savePuntaje(0);
  }
}
