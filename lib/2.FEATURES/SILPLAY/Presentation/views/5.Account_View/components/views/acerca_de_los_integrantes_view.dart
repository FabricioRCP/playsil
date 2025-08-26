import 'package:flutter/material.dart';

import '../intro_card.dart';

class AcercaDeLosIntegrantesView extends StatelessWidget {
  final String categoryName;
  final String categoryDescription;
  final List<Map<String, String>> integrantes;

  const AcercaDeLosIntegrantesView({
    super.key,
    required this.categoryName,
    required this.categoryDescription,
    required this.integrantes,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[900],
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.grey[900],
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Padding(
            padding: EdgeInsets.only(left: 25),
            child: Icon(Icons.arrow_back_ios, color: Colors.white),
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          IntroCard(
            title: categoryName,
            description: categoryDescription,
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              itemCount: integrantes.length,
              itemBuilder: (context, index) {
                final integrante = integrantes[index];
                return _buildIntegranteCard(integrante);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIntegranteCard(Map<String, String> integrante) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundImage: NetworkImage(integrante['imagenUrl'] ?? ''),
                backgroundColor: Colors.grey[300],
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      integrante['nombre'] ?? 'Nombre no disponible',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      integrante['rol'] ?? 'Rol no especificado',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[700],
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
