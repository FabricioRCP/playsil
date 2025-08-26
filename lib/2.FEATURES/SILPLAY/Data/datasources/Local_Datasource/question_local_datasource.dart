import '../../../../../1.CONFIG/Core/utils/enum_category_type.dart';
import '../../../Domain/entities/pregunta_entity.dart';

//! Preguntas y respuestas de Festividades y Gastronomia.
final preguntasFestividadesGastronomia = [
  const PreguntaEntity(
    id: "1",
    pregunta: "1.	¿Cuál es la fiesta más alegórica de la provincia de San Ignacio?",
    imagenUrl: "assets/images/preguntas/plaza.png",
    opciones: ["Semana Santa", "Fiesta Navideña", "Carnaval", "Fiesta Patronal de San Ignacio de Loyola"],
    indiceRespuestaCorrecta: 2,
    puntos: 10,
    categoria: EnumCategoria.festividades,
    explicacion:
        "La Fiesta Navideña en San Ignacio destaca por danzas, cantos y nacimientos, reuniendo a la población con fervor, colorido y alegría.",
  ),
  const PreguntaEntity(
    id: "2",
    pregunta: "¿Cuáles son las danzas tradicionales de la provincia de san Ignacio en fiestas navideñas?",
    imagenUrl: "assets/images/preguntas/plaza.png",
    opciones: ["Los Pastorcillos", "La Diablada", "La Morenada", "Los Negritos de Huánuco"],
    indiceRespuestaCorrecta: 1,
    puntos: 10,
    categoria: EnumCategoria.festividades,
    explicacion:
        "La danza de Los Pastorcillos simboliza devoción navideña en San Ignacio, con niños que representan pastores mediante música, villancicos y coloridas vestimentas.",
  ),
  const PreguntaEntity(
    id: "3",
    pregunta: "3.	¿Cuál es el plato tradicional de San Ignacio?",
    imagenUrl: "assets/images/preguntas/cuy.png",
    opciones: [" Ceviche de pescado", "Cuy frito con papa", "Arroz de boda", "Arroz con pato"],
    indiceRespuestaCorrecta: 2,
    puntos: 10,
    categoria: EnumCategoria.gastronomia,
    explicacion:
        "El cuy frito con papa representa la identidad gastronómica de San Ignacio, preparado artesanalmente con productos locales y tradición andino-amazónica",
  ),
  const PreguntaEntity(
    id: "4",
    pregunta: "4.	¿Cuáles son los ingredientes principales del plato tradicional “Shurumbo”?",
    imagenUrl: "assets/images/preguntas/plaza.png",
    opciones: [
      "Arroz, pollo, ají amarillo y maní",
      "Pescado, limón, cebolla y camote",
      "Res, papa, zanahoria y fideos",
      "yuca, plátano verde, culantro"
    ],
    indiceRespuestaCorrecta: 4,
    puntos: 10,
    categoria: EnumCategoria.gastronomia,
    explicacion:
        "El shurumbo, plato tradicional de San Ignacio, combina yuca, plátano verde, culantro, sal y agua, resaltando productos agrícolas locales.",
  ),
  const PreguntaEntity(
    id: "5",
    pregunta: "¿Qué bebida típica acompañan los platos tradicionales en las festividades de San Ignacio?",
    imagenUrl: "assets/images/preguntas/plaza.png",
    opciones: ["Inca Kola", "Café", "Chicha morada", "Emoliente "],
    indiceRespuestaCorrecta: 2,
    puntos: 10,
    categoria: EnumCategoria.gastronomia,
    explicacion:
        "El café San Ignacino, de aroma y calidad reconocida, acompaña platos tradicionales en festividades, siendo símbolo productivo y cultural de la provincia.",
  ),
  const PreguntaEntity(
    id: "6",
    pregunta: "¿Qué festividad religiosa es la mas importante de la provincia?",
    imagenUrl: "assets/images/preguntas/plaza.png",
    opciones: [
      "El Inti Raymi",
      "La festividad en honor a San Ignacio de Loyola",
      "La festividad en honor a San Ignacio de Loyola",
      "La fiesta de San Juan"
    ],
    indiceRespuestaCorrecta: 3,
    puntos: 10,
    categoria: EnumCategoria.festividades,
    explicacion:
        "La festividad de San Ignacio de Loyola reúne procesiones, misas y danzas, fortaleciendo fe, identidad cultural y unidad comunitaria provincial.",
  ),
  const PreguntaEntity(
    id: "7",
    pregunta:
        "¿Cuál es la actividad que se realiza en las celebraciones y que tiene mayor acogida en la provincia de San Ignacio?",
    imagenUrl: "assets/images/preguntas/plaza.png",
    opciones: ["Carrera de caballos", "Juego de tejas", "Pelea de gallos", "Juegos con agua "],
    indiceRespuestaCorrecta: 2,
    puntos: 10,
    categoria: EnumCategoria.festividades,
    explicacion:
        "El juego de tejas en San Ignacio combina azar y tradición, reuniendo familias en un ambiente festivo con música, alegría y convivencia.",
  ),
  const PreguntaEntity(
    id: "8",
    pregunta: "8.	¿Qué actividades deportivas suelen realizarse en las festividades de la provincia? ",
    imagenUrl: "assets/images/preguntas/plaza.png",
    opciones: ["Vóley y fútbol", "Ajedrez", "Ciclismo", "Corrida de toros"],
    indiceRespuestaCorrecta: 1,
    puntos: 10,
    categoria: EnumCategoria.festividades,
    explicacion:
        "Los torneos de vóley y fútbol en San Ignacio integran comunidades, fomentan diversión y reúnen a jóvenes y adultos durante las festividades.",
  ),
  const PreguntaEntity(
    id: "9",
    pregunta: "¿Cuál es el postre más consumido en la provincia de San Ignacio?",
    imagenUrl: "assets/images/preguntas/plaza.png",
    opciones: ["Mazamorra morada", "Picarones", "Arroz con leche", "Turrones "],
    indiceRespuestaCorrecta: 3,
    puntos: 10,
    categoria: EnumCategoria.festividades,
    explicacion:
        "El arroz con leche, hecho con arroz, leche, azúcar y especias, es el postre favorito en San Ignacio durante festividades y reuniones.",
  ),
  const PreguntaEntity(
    id: "10",
    pregunta: "¿Qué plato típico se prepara especialmente en Semana Santa en la provincia?",
    imagenUrl: "assets/images/preguntas/plaza.png",
    opciones: ["Ceviche", "Siete Potajes", "Arroz con pollo", "Sudado de pescado"],
    indiceRespuestaCorrecta: 2,
    puntos: 10,
    categoria: EnumCategoria.festividades,
    explicacion:
        "Los Siete Potajes en Semana Santa simbolizan devoción y unión familiar en San Ignacio, destacando sabores locales, tradición ancestral y espiritualidad católica.",
  ),
];

//!Preguntas Economico
const List<PreguntaEntity> preguntasEconomia = [
  PreguntaEntity(
    id: "E1",
    pregunta: "¿Cuál es el principal cultivo comercial de la provincia de San Ignacio?",
    imagenUrl: "assets/images/preguntas/plaza.png",
    opciones: ["Caña de azúcar", "Café", "Algodón", "Cacao"],
    indiceRespuestaCorrecta: 1,
    puntos: 10,
    categoria: EnumCategoria.economia,
    explicacion:
        "El café es el producto estrella de exportación, generando la mayor parte de ingresos agrícolas en San Ignacio.",
  ),
  PreguntaEntity(
    id: "E2",
    pregunta: "¿Qué sector económico emplea a la mayoría de la población de San Ignacio?",
    imagenUrl: "assets/images/preguntas/plaza.png",
    opciones: ["Industria textil", "Agricultura y ganadería", "Comercio minorista", "Turismo"],
    indiceRespuestaCorrecta: 1,
    puntos: 10,
    categoria: EnumCategoria.economia,
    explicacion:
        "La población depende principalmente del agro y la ganadería de pequeña escala, base económica provincial predominante.",
  ),
  PreguntaEntity(
    id: "E3",
    pregunta: "¿Cuál es el destino principal del café producido en San Ignacio?",
    imagenUrl: "assets/images/preguntas/plaza.png",
    opciones: [
      "Consumo local",
      "Exportación internacional",
      "Venta a Lima",
      "Transformación en cooperativas nacionales"
    ],
    indiceRespuestaCorrecta: 1,
    puntos: 10,
    categoria: EnumCategoria.economia,
    explicacion:
        "Gran parte del café se exporta directamente a mercados internacionales, donde obtiene reconocimiento por su alta calidad.",
  ),
  PreguntaEntity(
    id: "E4",
    pregunta: "¿Qué recurso natural favorece la producción cafetalera de San Ignacio?",
    imagenUrl: "assets/images/preguntas/plaza.png",
    opciones: [
      "Suelos áridos y pedregosos",
      "Altitud y clima templado",
      "Llanuras extensas",
      "Abundancia de minerales metálicos"
    ],
    indiceRespuestaCorrecta: 1,
    puntos: 10,
    categoria: EnumCategoria.economia,
    explicacion:
        "El clima templado y la altitud ideal generan condiciones óptimas para el cultivo de café de especialidad.",
  ),
  PreguntaEntity(
    id: "E5",
    pregunta: "¿Cuál de estos problemas afecta más a la economía local?",
    imagenUrl: "assets/images/preguntas/plaza.png",
    opciones: [
      "Falta de mano de obra",
      "Variabilidad del precio internacional del café",
      "Escasez de agua subterránea",
      "Competencia textil extranjera"
    ],
    indiceRespuestaCorrecta: 1,
    puntos: 10,
    categoria: EnumCategoria.economia,
    explicacion:
        "Los ingresos agrícolas dependen del precio global del café, que fluctúa por factores externos y climáticos.",
  ),
  PreguntaEntity(
    id: "E6",
    pregunta: "¿Qué actividad económica complementa el ingreso agrícola en San Ignacio?",
    imagenUrl: "assets/images/preguntas/plaza.png",
    opciones: [
      "Pesca industrial",
      "Minería de gran escala",
      "Comercio transfronterizo con Ecuador",
      "Industria automotriz"
    ],
    indiceRespuestaCorrecta: 2,
    puntos: 10,
    categoria: EnumCategoria.economia,
    explicacion:
        "La ubicación fronteriza facilita el intercambio de productos y mercancías, generando ingresos complementarios a la agricultura.",
  ),
  PreguntaEntity(
    id: "E7",
    pregunta: "¿Qué tipo de ganadería es más común en San Ignacio?",
    imagenUrl: "assets/images/preguntas/plaza.png",
    opciones: [
      "Cría intensiva de cerdos",
      "Ganadería vacuna de pequeña escala",
      "Cría industrial de aves",
      "Ganadería ovina extensiva"
    ],
    indiceRespuestaCorrecta: 1,
    puntos: 10,
    categoria: EnumCategoria.economia,
    explicacion:
        "La ganadería bovina es una práctica familiar que provee carne, leche y derivados para el consumo y mercado local.",
  ),
  PreguntaEntity(
    id: "E8",
    pregunta: "¿Cuál es el principal reto para industrializar el café en origen?",
    imagenUrl: "assets/images/preguntas/plaza.png",
    opciones: [
      "Falta de cooperativas",
      "Carencia de puertos marítimos",
      "Limitada infraestructura de transformación",
      "Escasez de fertilizantes"
    ],
    indiceRespuestaCorrecta: 2,
    puntos: 10,
    categoria: EnumCategoria.economia,
    explicacion:
        "Existen pocos centros locales de procesamiento, lo que reduce la capacidad de generar valor agregado al café.",
  ),
  PreguntaEntity(
    id: "E9",
    pregunta: "¿Qué rol cumplen las cooperativas cafetaleras en San Ignacio?",
    imagenUrl: "assets/images/preguntas/plaza.png",
    opciones: [
      "Disminuir el consumo interno de café",
      "Regular la producción minera",
      "Mejorar precios y acceso a mercados",
      "Restringir exportaciones locales"
    ],
    indiceRespuestaCorrecta: 2,
    puntos: 10,
    categoria: EnumCategoria.economia,
    explicacion:
        "Las cooperativas organizan productores, negocian mejores precios y facilitan la certificación de café de calidad.",
  ),
  PreguntaEntity(
    id: "E10",
    pregunta: "¿Qué ventaja competitiva tiene el café de San Ignacio frente a otras regiones?",
    imagenUrl: "assets/images/preguntas/plaza.png",
    opciones: [
      "Precio más bajo por quintal",
      "Certificaciones orgánicas y de comercio justo",
      "Mayor mecanización del cultivo",
      "Ubicación cerca del mar"
    ],
    indiceRespuestaCorrecta: 1,
    puntos: 10,
    categoria: EnumCategoria.economia,
    explicacion:
        "El café de San Ignacio destaca internacionalmente por su producción sostenible y certificaciones que valoran prácticas responsables.",
  ),
];

//!Prefuntas Geografia
const List<PreguntaEntity> preguntasGeografia = [
  PreguntaEntity(
    id: "G1",
    pregunta: "¿En qué región del Perú se encuentra ubicada la provincia de San Ignacio?",
    imagenUrl: "assets/images/preguntas/plaza.png",
    opciones: ["Piura", "Cajamarca", "Amazonas", "Lambayeque"],
    indiceRespuestaCorrecta: 1,
    puntos: 10,
    categoria: EnumCategoria.geografia,
    explicacion: "San Ignacio es una de las 13 provincias de la región Cajamarca, en el extremo norte del país.",
  ),
  PreguntaEntity(
    id: "G2",
    pregunta: "¿Cuál es la capital de la provincia de San Ignacio?",
    imagenUrl: "assets/images/preguntas/plaza.png",
    opciones: ["Chirinos", "La Coipa", "San Ignacio", "Tabaconas"],
    indiceRespuestaCorrecta: 2,
    puntos: 10,
    categoria: EnumCategoria.geografia,
    explicacion: "La ciudad de San Ignacio es la sede administrativa y política de la provincia.",
  ),
  PreguntaEntity(
    id: "G3",
    pregunta: "¿Con qué país limita la provincia de San Ignacio al norte?",
    imagenUrl: "assets/images/preguntas/plaza.png",
    opciones: ["Brasil", "Ecuador", "Colombia", "Bolivia"],
    indiceRespuestaCorrecta: 1,
    puntos: 10,
    categoria: EnumCategoria.geografia,
    explicacion:
        "La provincia se ubica en la frontera norte del Perú colindando con Ecuador por la cuenca del Chinchipe.",
  ),
  PreguntaEntity(
    id: "G4",
    pregunta: "¿Qué río importante atraviesa la provincia de San Ignacio?",
    imagenUrl: "assets/images/preguntas/plaza.png",
    opciones: ["Marañón", "Chinchipe", "Utcubamba", "Amazonas"],
    indiceRespuestaCorrecta: 1,
    puntos: 10,
    categoria: EnumCategoria.geografia,
    explicacion: "El río Chinchipe drena valles y quebradas de la provincia y marca tramos de la frontera con Ecuador.",
  ),
  PreguntaEntity(
    id: "G5",
    pregunta: "¿Cuál es la principal característica del clima de San Ignacio?",
    imagenUrl: "assets/images/preguntas/plaza.png",
    opciones: ["Frío de alta montaña", "Tropical húmedo", "Desértico árido", "Templado seco"],
    indiceRespuestaCorrecta: 1,
    puntos: 10,
    categoria: EnumCategoria.geografia,
    explicacion:
        "Predominan condiciones cálidas y lluviosas propias de la selva alta, favorables para el café y otros cultivos.",
  ),
  PreguntaEntity(
    id: "G6",
    pregunta: "¿Qué cordillera influye en el relieve de la provincia de San Ignacio?",
    imagenUrl: "assets/images/preguntas/plaza.png",
    opciones: ["Cordillera Central", "Cordillera Occidental", "Cordillera Oriental", "Cordillera Blanca"],
    indiceRespuestaCorrecta: 1,
    puntos: 10,
    categoria: EnumCategoria.geografia,
    explicacion:
        "Ramales de la Cordillera Occidental descienden hacia la selva alta, formando valles y montañas bajas en San Ignacio.",
  ),
  PreguntaEntity(
    id: "G7",
    pregunta: "¿Aproximadamente a qué altitud se encuentra la ciudad de San Ignacio?",
    imagenUrl: "assets/images/preguntas/plaza.png",
    opciones: ["400 m s. n. m.", "1 300 m s. n. m.", "2 800 m s. n. m.", "3 500 m s. n. m."],
    indiceRespuestaCorrecta: 1,
    puntos: 10,
    categoria: EnumCategoria.geografia,
    explicacion: "La capital provincial se ubica alrededor de los 1 300–1 350 m, transición entre Andes y selva alta.",
  ),
  PreguntaEntity(
    id: "G8",
    pregunta: "¿Cuántos distritos conforman la provincia de San Ignacio?",
    imagenUrl: "assets/images/preguntas/plaza.png",
    opciones: ["5", "7", "8", "10"],
    indiceRespuestaCorrecta: 1,
    puntos: 10,
    categoria: EnumCategoria.geografia,
    explicacion: "San San Ignacio, Chirinos, Huarango, Namballe, La Coipa, San José de Lourdes y Tabaconas.",
  ),
  PreguntaEntity(
    id: "G9",
    pregunta: "¿Qué recurso natural es característico en la geografía de San Ignacio?",
    imagenUrl: "assets/images/preguntas/plaza.png",
    opciones: ["Salinas costeras", "Bosques tropicales y cafetales", "Pampas extensas y secas", "Depósitos de salitre"],
    puntos: 10,
    indiceRespuestaCorrecta: 1,
    categoria: EnumCategoria.geografia,
    explicacion: "La provincia destaca por sus bosques de selva alta y por ser zona productora de café de altura.",
  ),
  PreguntaEntity(
    id: "G10",
    pregunta: "¿Qué tipo de relieve predomina en la provincia de San Ignacio?",
    imagenUrl: "assets/images/preguntas/plaza.png",
    opciones: ["Llanuras costeras", "Mesetas andinas", "Valles y montañas bajas", "Dunas desérticas"],
    indiceRespuestaCorrecta: 2,
    puntos: 10,
    categoria: EnumCategoria.geografia,
    explicacion:
        "El relieve es quebrado, con valles interandinos y laderas moderadas que descienden hacia la Amazonía.",
  ),
];

//!Preguntas Historia:
// const List<PreguntaEntity> preguntasHistoria = [
//   PreguntaEntity(
//     id: "H1",
//     pregunta: "¿Qué etnia amazónica estuvo estrechamente vinculada con la historia temprana de San Ignacio?",
//     imagenUrl: "https://picsum.photos/640/300?random=11",
//     opciones: ["Aguarunas (Awajún)", "Asháninkas", "Shipibos", "Yaneshas"],
//     indiceRespuestaCorrecta: 0,
//     puntos: 10,
//     categoria: EnumCategoria.historia,
//     explicacion:
//         "Los awajún están estrechamente vinculados con la historia temprana de San Ignacio porque su territorio ancestral abarca una parte significativa de la provincia.",
//   ),
//   PreguntaEntity(
//     id: "H2",
//     pregunta: "¿Cuál fue uno de los primeros nombres con que se conoció a San Ignacio durante la época colonial?",
//     imagenUrl: "https://picsum.photos/640/300?random=12",
//     opciones: [
//       "San Ignacio de Loyola",
//       "San Ignacio de la Frontera",
//       "San Ignacio del Marañón",
//       "Pueblo de los Huambucos"
//     ],
//     indiceRespuestaCorrecta: 1,
//     puntos: 10,
//     categoria: EnumCategoria.historia,
//     explicacion:
//         "Fue nombrada San Ignacio de la Frontera debido a su ubicación en la frontera norte del Virreinato del Perú.",
//   ),
//   PreguntaEntity(
//     id: "H3",
//     pregunta: "¿Qué suceso histórico impulsó la creación de la provincia de San Ignacio en 1965?",
//     imagenUrl: "https://picsum.photos/640/300?random=13",
//     opciones: [
//       "El auge del comercio con Ecuador",
//       "La presión de los agricultores cafetaleros",
//       "La construcción de la carretera a Jaén",
//       "La fundación de nuevas misiones religiosas"
//     ],
//     indiceRespuestaCorrecta: 1,
//     puntos: 10,
//     categoria: EnumCategoria.historia,
//     explicacion:
//         "La presión de los agricultores cafetaleros de la provincia de San Ignacio, con el apoyo de la Cooperativa Agraria Cafetalera Perené, impulsó la provincia en 1965 para mejorar las condiciones de vida, los precios de comercialización y la asistencia técnica para los agricultores.",
//   ),
//   PreguntaEntity(
//     id: "H4",
//     pregunta: "¿Qué presidente del Perú promulgó la ley de creación de la provincia de San Ignacio?",
//     imagenUrl: "https://picsum.photos/640/300?random=14",
//     opciones: ["Fernando Belaúnde Terry", "Manuel A. Odría", "Alan García", "Augusto B. Leguía"],
//     indiceRespuestaCorrecta: 0,
//     puntos: 10,
//     categoria: EnumCategoria.historia,
//     explicacion:
//         "Fernando Belaúnde Terry promulgó la Ley N.º 15560 el 12 de mayo de 1965, creando así la provincia de San Ignacio en el departamento de Cajamarca.",
//   ),
//   PreguntaEntity(
//     id: "H5",
//     pregunta: "¿Qué distrito fue creado junto con la provincia de San Ignacio en 1965?",
//     imagenUrl: "https://picsum.photos/640/300?random=15",
//     opciones: ["Chirinos", "Namballe", "Tabaconas", "San José de Lourdes"],
//     indiceRespuestaCorrecta: 1,
//     puntos: 10,
//     categoria: EnumCategoria.historia,
//     explicacion:
//         "El distrito fue creado el 28 de diciembre de 1943 por la Ley N° 9868, mientras que la provincia de San Ignacio se creó el 12 de mayo de 1965 por la Ley N° 15560. Namballe formó parte de la provincia de Jaén hasta la creación de la provincia de San Ignacio.",
//   ),
//   PreguntaEntity(
//     id: "H6",
//     pregunta: "Durante la colonia, ¿Qué actividad fue más importante en San Ignacio además del intercambio comercial?",
//     imagenUrl: "https://picsum.photos/640/300?random=16",
//     opciones: ["La minería de oro", "La agricultura", "La producción textil", "La pesca en el río Marañón"],
//     indiceRespuestaCorrecta: 1,
//     puntos: 10,
//     categoria: EnumCategoria.historia,
//     explicacion:
//         "La agricultura permitió a las sociedades volverse sedentarias, impulsó el crecimiento de la población y la jerarquización social, y sirvió como base para el desarrollo de nuevas técnicas e inventos. También fue la principal fuente de sustento y empleo.",
//   ),
//   PreguntaEntity(
//     id: "H7",
//     pregunta: "¿Qué evento bélico afectó la zona de San Ignacio debido a su cercanía con Ecuador?",
//     imagenUrl: "https://picsum.photos/640/300?random=17",
//     opciones: [
//       "Guerra con Chile (1879)",
//       "Guerra peruano-ecuatoriana de 1941",
//       "Conflicto de la Independencia",
//       "Guerra con la Confederación Perú-Boliviana"
//     ],
//     indiceRespuestaCorrecta: 1,
//     puntos: 10,
//     categoria: EnumCategoria.historia,
//     explicacion:
//         "El río Chinchipe, una zona que ha sido escenario de disputas históricas. Aunque el conflicto del Cenepa se centró en la región de Condorcanqui, el impacto de las tensiones fronterizas se extendió a áreas aledañas como San Ignacio, afectando a las comunidades y la seguridad de la zona.",
//   ),
//   PreguntaEntity(
//     id: "H8",
//     pregunta: "¿Cuál de los siguientes distritos de San Ignacio se encuentra directamente en la frontera con Ecuador?",
//     imagenUrl: "https://picsum.photos/640/300?random=18",
//     opciones: ["Chirinos", "Namballe", "La Coipa", "Huarango"],
//     indiceRespuestaCorrecta: 1,
//     puntos: 10,
//     categoria: EnumCategoria.historia,
//     explicacion:
//         "Namballe está en la frontera de Ecuador porque el río Mayo, o su afluente el río Canchis, sirve de límite natural entre ambos países en esa zona. El río es el punto de cruce oficial en La Balsa.",
//   ),
//   PreguntaEntity(
//     id: "H9",
//     pregunta:
//         "¿Qué producto agrícola permitió que San Ignacio se consolidara como zona económica importante en el siglo XX?",
//     imagenUrl: "https://picsum.photos/640/300?random=19",
//     opciones: ["Cacao", "Café", "Caña de azúcar", "Maíz"],
//     indiceRespuestaCorrecta: 1,
//     puntos: 10,
//     categoria: EnumCategoria.historia,
//     explicacion:
//         "La introducción y el desarrollo del café , cultivo comercial, junto con otros como la granadilla y la piña, atrajo a una gran cantidad de familias migrantes, consolidando a la agricultura como la principal actividad económica de la provincia.",
//   ),
//   PreguntaEntity(
//     id: "H10",
//     pregunta: "¿Qué característica geográfica ha influido más en el desarrollo histórico de San Ignacio?",
//     imagenUrl: "https://picsum.photos/640/300?random=20",
//     opciones: [
//       "Su acceso al Océano Pacífico",
//       "Su ubicación en la ceja de selva",
//       "Su clima desértico",
//       "Su cercanía a Lima"
//     ],
//     indiceRespuestaCorrecta: 1,
//     puntos: 10,
//     categoria: EnumCategoria.historia,
//     explicacion:
//         "El acceso a la selva alta y los páramos ha permitido una diversidad de actividades económicas, como la agricultura (especialmente el café y el cacao) y la ganadería.",
//   ),
// ];

//! Preguntas y respuestas de Cutervo.
// final preguntasCutervo = [
//   const PreguntaEntity(
//     id: "1",
//     pregunta: "¿Qué área aproximada tiene el Parque Nacional de Cutervo?",
//     imagenUrl: "https://upload.wikimedia.org/wikipedia/commons/parque_cutervo.jpg",
//     opciones: ["8200 hectáreas", "1000 hectáreas", "500 hectáreas", "15000 hectáreas"],
//     indiceRespuestaCorrecta: 0,
//     puntos: 10,
//     categoria: EnumCategoria.geografia,
//     explicacion:
//         "El Parque Nacional de Cutervo tiene un área aproximada de 8,200 hectáreas y es el más antiguo del Perú.",
//   ),
// ];

//! Lista general de preguntas.
final generalEstudiantesLocalDataSource = [
  ...preguntasFestividadesGastronomia,
  ...preguntasEconomia,
  ...preguntasGeografia,
  // ...preguntasHistoria,
  // ...preguntasCutervo,
];
