import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/bloc.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Perfil"),
        centerTitle: true,
        backgroundColor: Colors.purple,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildProfileHeader(),
            const SizedBox(height: 20),
            _buildStatsSection(context),
            const SizedBox(height: 20),
            _buildResourcesSection(context),
            const SizedBox(height: 20),
            _buildPowersSection(context),
            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }

  /// 🖼️ FOTO Y NOMBRE
  Widget _buildProfileHeader() {
    return const Column(
      children: [
        CircleAvatar(
          radius: 50,
          backgroundImage: AssetImage("assets/images/perfil_cat.png"), // Cambia por NetworkImage si es URL
        ),
        SizedBox(height: 10),
        Text(
          "Cuenta Incógnita",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  /// 📊 ESTADÍSTICAS
  Widget _buildStatsSection(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text("Estadísticas", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const Divider(),
            _buildStatRow("Partidas Jugadas", context.watch<PartidasJugadasCubit>().state.toString()),
            _buildStatRow("Puntaje Máximo", context.watch<PuntajeMaximoCubit>().state.toString()),
            _buildStatRow("Preguntas Totales", context.watch<TotalPreguntasCubit>().state.toString()),
            _buildStatRow("Correctas", context.watch<RespuestasCorrectasCubit>().state.toString()),
            _buildStatRow(
              "Incorrectas",
              (context.watch<TotalPreguntasCubit>().state - context.watch<RespuestasCorrectasCubit>().state).toString(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 16)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  /// 💰 RECURSOS (monedas, tokens, vidas)
  Widget _buildResourcesSection(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildResourceCard(Icons.monetization_on, Colors.amber, "Monedas", context.watch<MonedasCubit>().state),
        _buildResourceCard(Icons.token, Colors.cyan, "Tokens", context.watch<TokensCubit>().state),
        _buildResourceCard(Icons.favorite, Colors.red, "Vidas", context.watch<VidasCubit>().state.vidas),
      ],
    );
  }

  Widget _buildResourceCard(IconData icon, Color color, String title, int value) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: SizedBox(
          width: 80,
          child: Column(
            children: [
              Icon(icon, size: 32, color: color),
              const SizedBox(height: 4),
              Text(title, style: const TextStyle(fontSize: 14)),
              Text("$value", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            ],
          ),
        ),
      ),
    );
  }

  /// ⚡ PODERES (idea, skip, time)
  Widget _buildPowersSection(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text("Poderes", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const Divider(),
            _buildStatRow("Ideas 💡", context.watch<PowerIdeaCubit>().state.toString()),
            _buildStatRow("Skip ⏭", context.watch<PowerSkipCubit>().state.toString()),
            _buildStatRow("Tiempo ⏳", context.watch<PowerTimeCubit>().state.toString()),
          ],
        ),
      ),
    );
  }
}
