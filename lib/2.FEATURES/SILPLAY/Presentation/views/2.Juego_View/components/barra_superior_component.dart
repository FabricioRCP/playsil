import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../bloc/cubit_monedas/monedas_cubit.dart';
import '../../../bloc/cubit_vidas/vidas_cubit.dart';

class BarraSuperior extends StatelessWidget {
  final int correctas;
  final Size size;

  const BarraSuperior({
    super.key,
    required this.size,
    required this.correctas,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          buildTopButton(
            context: context,
            value: correctas,
            iconPath: "assets/images/buttons/corazon.png",
            size: size,
          ),
          BlocBuilder<VidasCubit, VidasState>(
            builder: (_, state) {
              final minutos = (state.segundosRestantes ~/ 60).toString().padLeft(2, '0');
              final segundos = (state.segundosRestantes % 60).toString().padLeft(2, '0');
              final extraText = state.vidas >= VidasCubit.maxVidas ? "Max" : "$minutos:$segundos";

              return buildTopButton(
                context: context,
                value: state.vidas,
                iconPath: "assets/images/buttons/corazon.png",
                extraText: extraText,
                size: size,
                isvida: true,
              );
            },
          ),

          // Monedas (MonedasCubit)
          BlocBuilder<MonedasCubit, int>(
            builder: (_, tokens) => buildTopButton(
              context: context,
              value: tokens,
              iconPath: "assets/images/buttons/moneda.png",
              size: size,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildTopButton({
    required BuildContext context,
    bool isvida = false,
    required int value,
    required String iconPath,
    required Size size,
    String extraText = "",
  }) {
    return Container(
      width: size.width * 0.25,
      padding: EdgeInsets.symmetric(
        horizontal: size.width * 0.02,
        vertical: size.height * 0.005,
      ),
      decoration: BoxDecoration(
        color: Colors.black87,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white, width: 1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Stack(
            children: [
              Image.asset(iconPath, width: size.width * 0.07),
              if (isvida)
                Positioned(
                  right: 9,
                  bottom: 0.5,
                  child: Text(
                    value.toString(),
                    key: ValueKey<int>(value),
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: size.width * 0.04,
                    ),
                  ),
                ),
            ],
          ),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            transitionBuilder: (child, animation) => ScaleTransition(
              scale: animation,
              child: FadeTransition(opacity: animation, child: child),
            ),
            child: Text(
              extraText.isNotEmpty ? extraText : value.toString(),
              key: ValueKey<String>(extraText.isNotEmpty ? extraText : value.toString()),
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: size.width * 0.04,
              ),
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
    );
  }
}
