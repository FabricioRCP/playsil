import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../1.CONFIG/Core/utils/shared/shared_preferences.dart';

class TokensCubit extends Cubit<int> {
  TokensCubit() : super(_loadTokens());

  /// Carga los tokens guardados o devuelve 0 por defecto.
  static int _loadTokens() {
    return LocalStorageService.prefs.getInt('tokens') ?? 0;
  }

  /// Guarda el valor actual de tokens
  void _saveTokens(int cantidad) {
    LocalStorageService.prefs.setInt('tokens', cantidad);
  }

  /// Incrementa tokens
  void incrementar(int cantidad) {
    final nuevoValor = state + cantidad;
    emit(nuevoValor);
    _saveTokens(nuevoValor);
  }

  /// Disminuye tokens (evita valores negativos)
  void disminuir(int cantidad) {
    final nuevoValor = (state - cantidad).clamp(0, 999999); // límite opcional
    emit(nuevoValor);
    _saveTokens(nuevoValor);
  }

  /// Reinicia tokens a cero
  void reset() {
    emit(0);
    _saveTokens(0);
  }
}
