import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../1.CONFIG/Core/utils/shared/shared_preferences.dart';

class UsernameCubit extends Cubit<String> {
  UsernameCubit() : super("Cargando...") {
    _initializeUsername();
  }

  Future<void> _initializeUsername() async {
    final savedUsername = LocalStorageService.prefs.getString('username');

    if (savedUsername != null && savedUsername.isNotEmpty) {
      emit(savedUsername);
    } else {
      emit("Cuenta Incógnita");
    }
  }

  void changeUsername(String username) {
    emit(username);
    LocalStorageService.prefs.setString('username', username);
  }
}
