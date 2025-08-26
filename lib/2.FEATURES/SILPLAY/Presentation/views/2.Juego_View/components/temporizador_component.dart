import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../Domain/entities/pregunta_entity.dart';
import 'final_page_component.dart';

class TemporizadorWidget extends StatelessWidget {
  final int segundosRestantes;
  final int duracionTotal;
  final int puntaje;
  final Size size;
  final List<bool> results;
  final List<PreguntaEntity> preguntas;
  final int vidas;

  const TemporizadorWidget({
    super.key,
    required this.segundosRestantes,
    required this.duracionTotal,
    required this.puntaje,
    required this.size,
    required this.results,
    required this.preguntas,
    required this.vidas,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: GestureDetector(
                onTap: () => _showExitGameDialog(context),
                child: SvgPicture.asset(
                  "assets/icons/others/salir_icon.svg",
                  color: Colors.white,
                  height: 25,
                ),
              ),
            ),
            Row(
              children: [
                Center(
                  child: SvgPicture.asset(
                    "assets/icons/others/temporizador_icon.svg",
                    color: Colors.white,
                    height: 25,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  "$segundosRestantes s",
                  style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(width: 45),
          ],
        ),
        const SizedBox(height: 5),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: LinearProgressIndicator(
            value: segundosRestantes / duracionTotal,
            backgroundColor: Colors.grey[700],
            valueColor: const AlwaysStoppedAnimation<Color>(Colors.green),
          ),
        ),
      ],
    );
  }

  void _showExitGameDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: const Color.fromARGB(232, 33, 33, 33),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Ícono decorativo
              const CircleAvatar(
                radius: 30,
                backgroundColor: Colors.red,
                child: Icon(Icons.exit_to_app, size: 30, color: Colors.white),
              ),
              const SizedBox(height: 16),
              const Text(
                "¿Salir de la partida?",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                "Perderás el progreso actual.\n¿Estás seguro de que quieres abandonar?",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.grey[400],
                    ),
                    child: const Text(
                      "Cancelar",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context); // Cierra el diálogo
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => FinalPageComponent(
                            correctas: puntaje,
                            size: size,
                            preguntas: preguntas,
                            results: results,
                            vidas: vidas,
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      "Salir",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
