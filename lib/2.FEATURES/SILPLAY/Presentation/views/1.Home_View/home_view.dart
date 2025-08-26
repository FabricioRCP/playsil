import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

import '../../../Data/datasources/Local_Datasource/question_local_datasource.dart';
import '../../bloc/bloc.dart';
import '../2.Juego_View/juego_view.dart';
import 'components/botones_top_component.dart';
import 'components/imagen_rotatoria_component.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int _currentGradientIndex = 0;
  late Timer _timer;

  final List<List<Color>> _pastelGradients = [
    [Colors.pink.shade100, Colors.purple.shade100],
    [Colors.blue.shade100, Colors.green.shade100],
    [Colors.yellow.shade100, Colors.orange.shade100],
    [Colors.teal.shade100, Colors.cyan.shade100],
    [Colors.lime.shade100, Colors.amber.shade100],
  ];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 5), (_) {
      setState(() {
        _currentGradientIndex = (_currentGradientIndex + 1) % _pastelGradients.length;
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void _showEditUsernameDialog(BuildContext context, String currentName) {
    final controller = TextEditingController(text: currentName);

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
                backgroundColor: Colors.orange,
                child: Icon(Icons.edit, size: 30, color: Colors.white),
              ),
              const SizedBox(height: 16),
              const Text(
                "Editar nombre",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.orange,
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: controller,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: "Nuevo nombre",
                  labelStyle: const TextStyle(color: Colors.white70),
                  filled: true,
                  fillColor: Colors.black45,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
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
                    child: const Text("Cancelar", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: () {
                      if (controller.text.trim().isNotEmpty) {
                        context.read<UsernameCubit>().changeUsername(controller.text.trim());
                      }
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 255, 111, 0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text("Guardar", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: AnimatedContainer(
        duration: const Duration(seconds: 2),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: _pastelGradients[_currentGradientIndex],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const BotonesTopComponent(),
              SizedBox(height: size.height * 0.03),

              //* Foto de perfil
              GestureDetector(
                onTap: () {
                  context.read<MonedasCubit>().incrementar(2);
                  context.read<VidasCubit>().incrementar(1);
                },
                child: CircleAvatar(
                  radius: size.width * 0.14,
                  backgroundImage: const AssetImage("assets/images/perfil_cat.png"),
                ),
              ),
              const SizedBox(height: 8),

              //* Nombre de usuario editable
              BlocBuilder<UsernameCubit, String>(
                builder: (_, username) => GestureDetector(
                  onTap: () => _showEditUsernameDialog(context, username),
                  child: Text(
                    username,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      decoration: TextDecoration.underline,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              SizedBox(height: size.height * 0.03),

              //* Imagen principal adaptable
              ImagenRotatoria(
                imagenes: const [
                  "assets/images/home_images/1.png",
                  "assets/images/home_images/2.png",
                  "assets/images/home_images/3.png",
                ],
                altura: size.height * 0.25,
              ),

              SizedBox(height: size.height * 0.03),

              //* Botón JUGAR YA
              Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF00C853), Color(0xFF2E7D32)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white, width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: ElevatedButton(
                  onPressed: () {
                    if (context.read<VidasCubit>().state.vidas <= 0) {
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
                                  child: Icon(Icons.favorite, size: 30, color: Colors.white),
                                ),
                                const SizedBox(height: 16),
                                const Text(
                                  "¡Sin vidas!",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.red,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                const Text(
                                  "No tienes vidas suficientes para jugar.\nRecarga para continuar.",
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
                                        "Cerrar",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    ElevatedButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                        // Aquí podrías navegar a una pantalla de tienda o recarga
                                        // Navigator.pushNamed(context, "/tienda");
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.red,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                      ),
                                      child: const Text(
                                        "Esperar",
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
                      return;
                    }

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => JuegoScreen(
                          preguntas: generalEstudiantesLocalDataSource,
                          vidas: context.read<VidasCubit>().state.vidas,
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: size.width * 0.2,
                      vertical: size.height * 0.02,
                    ),
                  ),
                  child: const Text(
                    "🚀 ¡JUGAR YA!",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.5,
                      shadows: [
                        Shadow(
                          blurRadius: 4.0,
                          color: Colors.black54,
                          offset: Offset(1, 1),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const Spacer(),

              //* Estadísticas inferiores adaptables
              _buildStats(size),

              SizedBox(height: size.height * 0.03),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStats(Size size) {
    return Container(
      width: size.width * 0.9,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF4CAF50), Color(0xFF2E7D32)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      padding: EdgeInsets.symmetric(
        vertical: size.height * 0.02,
        horizontal: size.width * 0.05,
      ),
      margin: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          BlocBuilder<RespuestasCorrectasCubit, int>(
            builder: (_, rptCorrectas) => _buildStatWithSvg(
              "Rpts Correctas",
              rptCorrectas,
              "assets/icons/others/trofeo_icon.svg",
            ),
          ),
          BlocBuilder<PuntajeMaximoCubit, int>(
            builder: (_, puntaje) => _buildStatWithSvg(
              "Puntaje Máximo",
              puntaje,
              "assets/icons/others/estrella_icon.svg",
            ),
          ),
          BlocBuilder<PartidasJugadasCubit, int>(
            builder: (_, jugadas) => _buildStatWithSvg(
              "Total Partidas",
              jugadas,
              "assets/icons/others/mando_icon.svg",
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatWithSvg(String title, int value, String iconPath) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgPicture.asset(
          iconPath,
          color: Colors.white,
          height: 28,
        ),
        const SizedBox(height: 8),
        Text(
          title,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 4),
        Text(
          "$value",
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}
