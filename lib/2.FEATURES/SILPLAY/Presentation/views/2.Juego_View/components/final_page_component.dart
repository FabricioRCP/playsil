import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../Data/datasources/Local_Datasource/question_local_datasource.dart';
import '../../../../Domain/entities/pregunta_entity.dart';
import '../../../bloc/bloc.dart';
import '../../0.Navigator_Bar_View/navigator_bar_view.dart';
import '../juego_view.dart';

class FinalPageComponent extends StatelessWidget {
  final int correctas;
  final Size size;
  final List<PreguntaEntity> preguntas;
  final List<bool> results;
  final int vidas;

  const FinalPageComponent({
    super.key,
    required this.correctas,
    required this.size,
    required this.preguntas,
    required this.results,
    required this.vidas,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black87,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text(
              "Juego Finalizado",
              style: TextStyle(
                color: Colors.amberAccent,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "Correctas: $correctas",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
              ),
            ),
            const SizedBox(height: 20),

            // Lista animada
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: preguntas.length,
                itemBuilder: (context, index) {
                  final pregunta = preguntas[index];
                  final bool correcta = results[index];

                  return TweenAnimationBuilder(
                    duration: Duration(milliseconds: 300 + index * 100),
                    tween: Tween<double>(begin: 0, end: 1),
                    builder: (_, double value, child) {
                      return Opacity(
                        opacity: value,
                        child: Transform.translate(
                          offset: Offset(0, (1 - value) * 20),
                          child: Card(
                            color: Colors.white10,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    pregunta.pregunta,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 6),

                                  // Estado de la respuesta
                                  Row(
                                    children: [
                                      Icon(
                                        correcta ? Icons.check_circle : Icons.cancel,
                                        color: correcta ? Colors.greenAccent : Colors.redAccent,
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        correcta ? "Correcto" : "Incorrecto",
                                        style: TextStyle(
                                          color: correcta ? Colors.greenAccent : Colors.redAccent,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 6),
                                  Text(
                                    "Respuesta correcta: ${pregunta.opciones[pregunta.indiceRespuestaCorrecta]}",
                                    style: const TextStyle(
                                      color: Colors.greenAccent,
                                    ),
                                  ),

                                  if (pregunta.explicacion != null) ...[
                                    const SizedBox(height: 4),
                                    Text(
                                      pregunta.explicacion!,
                                      style: const TextStyle(
                                        color: Colors.white70,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ]
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            // Botones finales
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        backgroundColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ).copyWith(
                        backgroundColor: WidgetStateProperty.resolveWith(
                          (states) => null,
                        ),
                      ),
                      onPressed: () {
                        _extrasacciones(context);
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const NavigatorBarView(initialIndex: 0),
                          ),
                        );
                      },
                      child: Ink(
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Colors.blueAccent, Colors.lightBlue],
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          alignment: Alignment.center,
                          child: const Text(
                            "Home",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        backgroundColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      onPressed: () {
                        _extrasacciones(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => JuegoScreen(
                              preguntas: generalEstudiantesLocalDataSource,
                              vidas: vidas,
                            ),
                          ),
                        );
                      },
                      child: Ink(
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Colors.green, Colors.lightGreen],
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          alignment: Alignment.center,
                          child: const Text(
                            "Jugar otra vez",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _extrasacciones(BuildContext context) {
    context.read<PartidasJugadasCubit>().incrementar();
    context.read<PuntajeMaximoCubit>().actualizarSiEsMayor(correctas);
    context.read<TokensCubit>().incrementar(1);
  }
}
