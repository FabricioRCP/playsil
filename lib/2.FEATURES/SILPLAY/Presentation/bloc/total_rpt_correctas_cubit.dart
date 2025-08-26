import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../1.CONFIG/Core/utils/shared/shared_preferences.dart';

class RespuestasCorrectasCubit extends Cubit<int> {
  RespuestasCorrectasCubit() : super(_loadRespuestas());

  /// Carga las respuestas correctas guardadas o devuelve 0 por defecto.
  static int _loadRespuestas() {
    return LocalStorageService.prefs.getInt('respuestas_correctas') ?? 0;
  }

  /// Guarda el valor actual de respuestas correctas
  void _saveRespuestas(int cantidad) {
    LocalStorageService.prefs.setInt('respuestas_correctas', cantidad);
  }

  /// Incrementa en exactamente 1
  void incrementar() {
    final nuevoValor = state + 1;
    emit(nuevoValor);
    _saveRespuestas(nuevoValor);
  }

  /// Reinicia respuestas correctas a cero
  void reset() {
    emit(0);
    _saveRespuestas(0);
  }
}
