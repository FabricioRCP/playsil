import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../1.CONFIG/Core/utils/shared/shared_preferences.dart';

class VidasState {
  final int vidas;
  final int segundosRestantes;

  VidasState({required this.vidas, required this.segundosRestantes});

  VidasState copyWith({int? vidas, int? segundosRestantes}) {
    return VidasState(
      vidas: vidas ?? this.vidas,
      segundosRestantes: segundosRestantes ?? this.segundosRestantes,
    );
  }
}

class VidasCubit extends Cubit<VidasState> {
  static const int maxVidas = 5;
  static const int segundosPorVida = 300; // 5 minutos
  Timer? _timer;

  VidasCubit() : super(_loadInitialState()) {
    _iniciarTimer();
  }

  static VidasState _loadInitialState() {
    final vidas = LocalStorageService.prefs.getInt('vidas') ?? maxVidas;
    final ultimoTiempo = LocalStorageService.prefs.getInt('ultimoTiempo') ?? DateTime.now().millisecondsSinceEpoch;

    final ahora = DateTime.now().millisecondsSinceEpoch;
    final diferencia = ((ahora - ultimoTiempo) / 1000).floor();

    int vidasCalculadas = vidas;
    int segundosRestantes = segundosPorVida;

    if (vidas < maxVidas) {
      final vidasExtra = diferencia ~/ segundosPorVida;
      vidasCalculadas = (vidas + vidasExtra).clamp(0, maxVidas);
      if (vidasCalculadas < maxVidas) {
        segundosRestantes = segundosPorVida - (diferencia % segundosPorVida);
      } else {
        segundosRestantes = 0;
      }
    } else {
      segundosRestantes = 0;
    }

    return VidasState(vidas: vidasCalculadas, segundosRestantes: segundosRestantes);
  }

  void _iniciarTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (state.vidas < maxVidas) {
        if (state.segundosRestantes > 1) {
          emit(state.copyWith(segundosRestantes: state.segundosRestantes - 1));
        } else {
          incrementar(1);
        }
      }
    });
  }

  void incrementar(int cantidad) {
    final nuevoValor = (state.vidas + cantidad).clamp(0, maxVidas);
    _guardarEstado(nuevoValor);
    emit(state.copyWith(
      vidas: nuevoValor,
      segundosRestantes: nuevoValor < maxVidas ? segundosPorVida : 0,
    ));
  }

  void disminuir(int cantidad) {
    final nuevoValor = (state.vidas - cantidad).clamp(0, maxVidas);
    _guardarEstado(nuevoValor);
    emit(state.copyWith(
      vidas: nuevoValor,
      segundosRestantes: nuevoValor < maxVidas ? segundosPorVida : 0,
    ));
  }

  void _guardarEstado(int vidas) {
    LocalStorageService.prefs.setInt('vidas', vidas);
    LocalStorageService.prefs.setInt('ultimoTiempo', DateTime.now().millisecondsSinceEpoch);
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
