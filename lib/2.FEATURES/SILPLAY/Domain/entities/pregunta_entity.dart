import '../../../../1.CONFIG/Core/utils/enum_category_type.dart';

class PreguntaEntity {
  final String id;
  final String pregunta; // Texto de la pregunta
  final String imagenUrl; // Imagen ilustrativa
  final List<String> opciones; // Lista de 4 respuestas
  final int indiceRespuestaCorrecta; // Índice de la opción correcta (0 al 3)
  final int puntos; // Puntos que otorga la pregunta
  final EnumCategoria categoria; // Ej. "Geografía", "Historia", "Gastronomía"
  final String? explicacion; // Breve explicación cultural si se desea mostrar

  const PreguntaEntity({
    required this.id,
    required this.pregunta,
    required this.imagenUrl,
    required this.opciones,
    required this.indiceRespuestaCorrecta,
    required this.puntos,
    required this.categoria,
    this.explicacion,
  });
}
