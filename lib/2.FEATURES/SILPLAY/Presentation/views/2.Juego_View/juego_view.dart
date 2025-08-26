import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../Domain/entities/pregunta_entity.dart';
import '../../bloc/bloc.dart';
import 'components/barra_superior_component.dart';
import 'components/final_page_component.dart';
import 'components/temporizador_component.dart';

class JuegoScreen extends StatefulWidget {
  final List<PreguntaEntity> preguntas;
  final int vidas;

  const JuegoScreen({super.key, required this.preguntas, required this.vidas});

  @override
  State<JuegoScreen> createState() => _JuegoScreenState();
}

class _JuegoScreenState extends State<JuegoScreen> {
  int indicePregunta = 0;
  int correctas = 0;
  int segundosRestantes = 120;
  bool juegoFinalizado = false;
  Timer? _timer;
  List<PreguntaEntity> preguntasRespondidas = [];
  List<bool> answersResults = []; // true si es correcto, false si es incorrecto

  @override
  void initState() {
    super.initState();

    // Mezclamos preguntas
    widget.preguntas.shuffle(Random());

    _iniciarTemporizador();
  }

  void _iniciarTemporizador() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (segundosRestantes > 0) {
        setState(() => segundosRestantes--);
      } else {
        _finalizarJuego();
      }
    });
  }

  void _responder(int indiceSeleccionado, int correctAnswer) {
    final pregunta = widget.preguntas[indicePregunta];

    // Guardamos la pregunta respondida (podrías guardar también si fue correcta o no)
    preguntasRespondidas.add(pregunta);

    final bool isCorrect = indiceSeleccionado == correctAnswer;
    answersResults.add(isCorrect);

    if (indiceSeleccionado == pregunta.indiceRespuestaCorrecta) {
      setState(() => correctas += 1);
      context.read<MonedasCubit>().incrementar(3);
      context.read<TotalPreguntasCubit>().incrementar();
      context.read<RespuestasCorrectasCubit>().incrementar();
    } else {
      context.read<VidasCubit>().disminuir(1);
      context.read<MonedasCubit>().disminuir(1);
      context.read<TotalPreguntasCubit>().incrementar();
      if (widget.vidas <= 0) {
        _finalizarJuego();
        return;
      }
    }

    if (indicePregunta < widget.preguntas.length - 1) {
      setState(() => indicePregunta++);
    } else {
      _finalizarJuego();
    }
  }

  void _finalizarJuego() {
    _timer?.cancel();
    setState(() => juegoFinalizado = true);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  //*~~~~~Build de Widget~~~~~.
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    if (juegoFinalizado) {
      return FinalPageComponent(
        correctas: correctas,
        size: size,
        preguntas: preguntasRespondidas,
        results: answersResults,
        vidas: widget.vidas,
      );
    }

    final pregunta = widget.preguntas[indicePregunta];

    return Scaffold(
      backgroundColor: Colors.black87,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            BarraSuperior(
              correctas: correctas,
              size: size,
            ),
            const SizedBox(height: 10),
            TemporizadorWidget(
              size: size,
              puntaje: correctas,
              segundosRestantes: segundosRestantes,
              preguntas: preguntasRespondidas,
              results: answersResults,
              vidas: widget.vidas,
              duracionTotal: 120,
            ),
            const SizedBox(height: 10),
            _ImagenPregunta(
              assetPath: pregunta.imagenUrl,
              size: size,
            ),
            const SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                pregunta.pregunta,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 15),
            Expanded(
              child: _OpcionesGrid(
                opciones: pregunta.opciones,
                onSeleccion: _responder,
                correctAnswer: pregunta.indiceRespuestaCorrecta,
              ),
            ),
            _buildPowerUps(size),
            SizedBox(height: size.height * 0.03),
          ],
        ),
      ),
    );
  }
}

// =================== WIDGETS MODULARES ===================

Widget _buildPowerUps(Size size) {
  return Container(
    height: size.height * 0.15,
    width: size.width * 0.9,
    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
    margin: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.black.withOpacity(0.4), // Fondo transparente
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: Colors.white.withOpacity(0.5), width: 1.5),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.2),
          blurRadius: 6,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildPowerUpButton(
          icon: Icons.flash_on,
          color: Colors.yellow,
          cantidad: 5,
          onPressed: () {
            // Acción del primer potenciador
          },
        ),
        _buildPowerUpButton(
          icon: Icons.shield,
          color: Colors.blue,
          cantidad: 3,
          onPressed: () {
            // Acción del segundo potenciador
          },
        ),
        _buildPowerUpButton(
          icon: Icons.favorite,
          color: Colors.red,
          cantidad: 2,
          onPressed: () {
            // Acción del tercer potenciador
          },
        ),
      ],
    ),
  );
}

Widget _buildPowerUpButton({
  required IconData icon,
  required Color color,
  required int cantidad,
  required VoidCallback onPressed,
}) {
  return Stack(
    children: [
      InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(50),
        child: SizedBox(
          width: 80,
          height: 90,
          child: Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withOpacity(0.85),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.5),
                  blurRadius: 8,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: Icon(
              icon,
              size: 32,
              color: Colors.white,
            ),
          ),
        ),
      ),
      Positioned(
        bottom: 0,
        right: 0,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(100),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 4,
              ),
            ],
          ),
          child: Text(
            cantidad.toString(),
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
      ),
    ],
  );
}

class _ImagenPregunta extends StatelessWidget {
  final String assetPath;
  final Size size;

  const _ImagenPregunta({required this.assetPath, required this.size});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: Image.asset(
        assetPath,
        height: size.height * 0.25,
        width: size.width * 0.6,
        fit: BoxFit.cover,
      ),
    );
  }
}

class _OpcionesGrid extends StatelessWidget {
  final List<String> opciones;
  final Function(int, int) onSeleccion;
  final int correctAnswer;

  const _OpcionesGrid({
    required this.opciones,
    required this.onSeleccion,
    required this.correctAnswer,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 2.4,
      ),
      itemCount: opciones.length,
      itemBuilder: (context, index) {
        return InkWell(
          onTap: () => onSeleccion(index, correctAnswer),
          borderRadius: BorderRadius.circular(16),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.green.shade400, Colors.green.shade700],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.green.withOpacity(0.4),
                  offset: const Offset(0, 4),
                  blurRadius: 8,
                ),
              ],
            ),
            child: Center(
              child: Text(
                opciones[index],
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
