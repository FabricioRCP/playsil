import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc.dart';

class StoreCubit extends Cubit<void> {
  final MonedasCubit monedasCubit;
  final TokensCubit tokensCubit;
  final VidasCubit vidasCubit;
  final PowerIdeaCubit ideaCubit;
  final PowerSkipCubit skipCubit;
  final PowerTimeCubit timeCubit;

  StoreCubit({
    required this.monedasCubit,
    required this.tokensCubit,
    required this.vidasCubit,
    required this.ideaCubit,
    required this.skipCubit,
    required this.timeCubit,
  }) : super(null);

  bool comprarConMonedas(int costo, Function accion) {
    if (monedasCubit.state >= costo) {
      monedasCubit.disminuir(costo);
      accion();
      return true;
    }
    return false;
  }

  bool comprarConTokens(int costo, Function accion) {
    if (tokensCubit.state >= costo) {
      tokensCubit.disminuir(costo);
      accion();
      return true;
    }
    return false;
  }

  // Ejemplos de compra:
  bool comprarVidas(int cantidad, int costo, {bool conTokens = false}) {
    return conTokens
        ? comprarConTokens(costo, () => vidasCubit.incrementar(cantidad))
        : comprarConMonedas(costo, () => vidasCubit.incrementar(cantidad));
  }

  bool comprarIdeas(int cantidad, int costo, {bool conTokens = false}) {
    return conTokens
        ? comprarConTokens(costo, () => ideaCubit.comprar(cantidad))
        : comprarConMonedas(costo, () => ideaCubit.comprar(cantidad));
  }

  bool comprarSkips(int cantidad, int costo, {bool conTokens = false}) {
    return conTokens
        ? comprarConTokens(costo, () => skipCubit.comprar(cantidad))
        : comprarConMonedas(costo, () => skipCubit.comprar(cantidad));
  }

  bool comprarTiempo(int cantidad, int costo, {bool conTokens = false}) {
    return conTokens
        ? comprarConTokens(costo, () => timeCubit.comprar(cantidad))
        : comprarConMonedas(costo, () => timeCubit.comprar(cantidad));
  }
}
