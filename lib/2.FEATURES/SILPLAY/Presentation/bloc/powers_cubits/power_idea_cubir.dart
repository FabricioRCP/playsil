import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../1.CONFIG/Core/utils/shared/shared_preferences.dart';

class PowerIdeaCubit extends Cubit<int> {
  PowerIdeaCubit() : super(_loadPowerIdeas());

  /// Carga las ideas guardadas o devuelve 0 por defecto.
  static int _loadPowerIdeas() {
    return LocalStorageService.prefs.getInt('power_ideas') ?? 0;
  }

  /// Guarda el valor actual en SharedPreferences
  void _savePowerIdeas(int cantidad) {
    LocalStorageService.prefs.setInt('power_ideas', cantidad);
  }

  /// Incrementa las ideas (comprar por unidad o varios)
  void comprar(int cantidad) {
    final nuevoValor = state + cantidad;
    emit(nuevoValor);
    _savePowerIdeas(nuevoValor);
  }

  /// Disminuye las ideas (usarlas/gastarlas) evitando negativos
  void gastar(int cantidad) {
    final nuevoValor = (state - cantidad).clamp(0, 999999);
    emit(nuevoValor);
    _savePowerIdeas(nuevoValor);
  }

  /// Reinicia las ideas a cero
  void reset() {
    emit(0);
    _savePowerIdeas(0);
  }
}
