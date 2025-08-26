import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../1.CONFIG/Core/utils/shared/shared_preferences.dart';

class PowerTimeCubit extends Cubit<int> {
  PowerTimeCubit() : super(_loadTimePower());

  /// Carga el poder de tiempo guardado o devuelve 0 por defecto
  static int _loadTimePower() {
    return LocalStorageService.prefs.getInt('time_power') ?? 0;
  }

  /// Guarda el valor actual en SharedPreferences
  void _saveTimePower(int cantidad) {
    LocalStorageService.prefs.setInt('time_power', cantidad);
  }

  /// Comprar poder de tiempo (puede ser 1 o varios)
  void comprar(int cantidad) {
    final nuevoValor = state + cantidad;
    emit(nuevoValor);
    _saveTimePower(nuevoValor);
  }

  /// Usar poder de tiempo (restar evitando negativos)
  void usar(int cantidad) {
    final nuevoValor = (state - cantidad).clamp(0, 999999);
    emit(nuevoValor);
    _saveTimePower(nuevoValor);
  }

  /// Reiniciar poderes de tiempo a cero
  void reset() {
    emit(0);
    _saveTimePower(0);
  }
}
