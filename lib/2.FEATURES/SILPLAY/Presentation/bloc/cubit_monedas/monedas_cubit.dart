import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../1.CONFIG/Core/utils/shared/shared_preferences.dart';

class MonedasCubit extends Cubit<int> {
  MonedasCubit() : super(_loadMonedas());

  /// Carga las monedas guardadas o devuelve 0 por defecto.
  static int _loadMonedas() {
    return LocalStorageService.prefs.getInt('monedas') ?? 0;
  }

  /// Guarda el valor actual en SharedPreferences
  void _saveMonedas(int cantidad) {
    LocalStorageService.prefs.setInt('monedas', cantidad);
  }

  /// Incrementa las monedas
  void incrementar(int cantidad) {
    final nuevoValor = state + cantidad;
    emit(nuevoValor);
    _saveMonedas(nuevoValor);
  }

  /// Disminuye las monedas (evita valores negativos)
  void disminuir(int cantidad) {
    final nuevoValor = (state - cantidad).clamp(0, 999999); // límite opcional
    emit(nuevoValor);
    _saveMonedas(nuevoValor);
  }

  /// Reinicia monedas a cero
  void reset() {
    emit(0);
    _saveMonedas(0);
  }
}
