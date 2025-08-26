import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../1.CONFIG/Core/utils/shared/shared_preferences.dart';

class PowerSkipCubit extends Cubit<int> {
  PowerSkipCubit() : super(_loadPowerSkips());

  /// Carga los skips guardados o devuelve 0 por defecto.
  static int _loadPowerSkips() {
    return LocalStorageService.prefs.getInt('power_skips') ?? 0;
  }

  /// Guarda el valor actual en SharedPreferences
  void _savePowerSkips(int cantidad) {
    LocalStorageService.prefs.setInt('power_skips', cantidad);
  }

  /// Incrementa los skips (comprar por unidad o varios)
  void comprar(int cantidad) {
    final nuevoValor = state + cantidad;
    emit(nuevoValor);
    _savePowerSkips(nuevoValor);
  }

  /// Disminuye los skips (usarlos/gastarlos) evitando negativos
  void gastar(int cantidad) {
    final nuevoValor = (state - cantidad).clamp(0, 999999);
    emit(nuevoValor);
    _savePowerSkips(nuevoValor);
  }

  /// Reinicia los skips a cero
  void reset() {
    emit(0);
    _savePowerSkips(0);
  }
}
