import 'dart:async';

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';

class ImagenRotatoria extends StatefulWidget {
  final List<String> imagenes;
  final Duration intervalo;
  final double altura;

  const ImagenRotatoria({
    super.key,
    required this.imagenes,
    this.intervalo = const Duration(seconds: 4),
    required this.altura,
  });

  @override
  State<ImagenRotatoria> createState() => _ImagenRotatoriaState();
}

class _ImagenRotatoriaState extends State<ImagenRotatoria> {
  int _indiceActual = 0;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(widget.intervalo, (timer) {
      setState(() {
        _indiceActual = (_indiceActual + 1) % widget.imagenes.length;
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.altura,
      child: Center(
        child: FadeIn(
          key: ValueKey<int>(_indiceActual), // para reiniciar animación en cambio
          duration: const Duration(milliseconds: 800),
          child: Image.asset(
            widget.imagenes[_indiceActual],
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
