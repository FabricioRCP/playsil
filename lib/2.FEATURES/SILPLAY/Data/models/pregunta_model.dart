import '../../../../1.CONFIG/Core/utils/enum_category_type.dart';
import '../../Domain/entities/pregunta_entity.dart';

class PreguntaModel extends PreguntaEntity {
  const PreguntaModel({
    required super.id,
    required super.pregunta,
    required super.imagenUrl,
    required super.opciones,
    required super.indiceRespuestaCorrecta,
    required super.puntos,
    required super.categoria,
    super.explicacion,
  });

  /// Crea un modelo a partir de un mapa.
  factory PreguntaModel.fromMap(Map<String, dynamic> map) {
    return PreguntaModel(
      id: map['id'] ?? '',
      pregunta: map['pregunta'] ?? '',
      imagenUrl: map['imagenUrl'] ?? '',
      opciones: List<String>.from(map['opciones'] ?? []),
      indiceRespuestaCorrecta: map['indiceRespuestaCorrecta'] ?? 0,
      puntos: map['puntos'] ?? 0,
      categoria: _categoriaFromString(map['categoria']),
      explicacion: map['explicacion'],
    );
  }

  /// Convierte el modelo a un mapa.
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'pregunta': pregunta,
      'imagenUrl': imagenUrl,
      'opciones': opciones,
      'indiceRespuestaCorrecta': indiceRespuestaCorrecta,
      'puntos': puntos,
      'categoria': categoria.name, // Guarda como string
      'explicacion': explicacion,
    };
  }

  /// Crea una instancia vacía (útil para inicializaciones).
  factory PreguntaModel.empty() {
    return const PreguntaModel(
      id: '',
      pregunta: '',
      imagenUrl: '',
      opciones: [],
      indiceRespuestaCorrecta: 0,
      puntos: 0,
      categoria: EnumCategoria.geografia,
      explicacion: null,
    );
  }

  /// Convierte un string a `EmunCategoria` de forma segura.
  static EnumCategoria _categoriaFromString(String? value) {
    if (value == null) return EnumCategoria.geografia;
    return EnumCategoria.values.firstWhere(
      (e) => e.name.toLowerCase() == value.toLowerCase(),
      orElse: () => EnumCategoria.geografia,
    );
  }
}
