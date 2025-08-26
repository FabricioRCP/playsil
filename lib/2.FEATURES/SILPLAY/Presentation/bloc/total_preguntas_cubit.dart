import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../1.CONFIG/Core/utils/shared/shared_preferences.dart';

class TotalPreguntasCubit extends Cubit<int> {
  TotalPreguntasCubit() : super(_loadTotal());

  /// Carga el total de preguntas guardadas o devuelve 0 por defecto.
  static int _loadTotal() {
    return LocalStorageService.prefs.getInt('total_preguntas') ?? 0;
  }

  /// Guarda el valor actual del total de preguntas
  void _saveTotal(int cantidad) {
    LocalStorageService.prefs.setInt('total_preguntas', cantidad);
  }

  /// Incrementa en exactamente 1
  void incrementar() {
    final nuevoValor = state + 1;
    emit(nuevoValor);
    _saveTotal(nuevoValor);
  }

  /// Reinicia el total a cero
  void reset() {
    emit(0);
    _saveTotal(0);
  }
}
