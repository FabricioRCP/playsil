<img src="android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png" width="110" alt="Ícono de PLAYSIL">

# PLAYSIL · Trivia de San Ignacio

**PLAYSIL** es un juego de trivia educativo sobre la provincia de **San Ignacio (Cajamarca, Perú)**. Tiene preguntas de geografía, historia, cultura, gastronomía, economía y festividades. Cada pregunta trae una imagen y una explicación de la respuesta. Las partidas se juegan con vidas, monedas y poderes. Es parte del mismo proyecto que [SILFY](https://github.com/FabricioRCP/SILFY---APP-SAN-IGNACIO).

> 📅 **Hecha en agosto de 2025**, programada a mano. Era una época en que la IA recién empezaba a ser una herramienta útil (2023-2025) y el *vibe coding* todavía no era una forma común de programar. Todo el código lo escribí yo mientras aprendía Flutter.

**Juega en la web:** https://playsil.vercel.app

## Funciones

- **Trivia por categorías:** geografía, historia, cultura, gastronomía, economía y festividades.
- Explicación de la respuesta correcta después de cada pregunta.
- **Vidas, monedas y tokens** que se ganan al jugar.
- **Poderes:** pista (idea), saltar pregunta y más tiempo.
- **Tienda** para comprar vidas y poderes con monedas o tokens.
- **Perfil con estadísticas:** partidas jugadas, puntaje máximo, preguntas respondidas y aciertos.
- Nombre de usuario y tema claro u oscuro.
- Todo el progreso se guarda en el dispositivo con shared_preferences, sin necesidad de cuenta.

## Capturas

| Inicio | Pregunta | Tienda |
|---|---|---|
| <img src="docs/capturas/playsil-1.png" width="240" alt="Inicio"> | <img src="docs/capturas/playsil-2.png" width="240" alt="Pregunta"> | <img src="docs/capturas/playsil-3.png" width="240" alt="Tienda"> |

## Tecnologías

- **Flutter** y **Dart** (SDK `^3.5.2`), para web y Android.
- **Estado:** flutter_bloc, con un Cubit para cada cosa (monedas, vidas, tokens, poderes, estadísticas, tema y usuario).
- **Persistencia:** shared_preferences.
- **Interfaz:** flutter_svg, animate_do, smooth_page_indicator y url_launcher.
- **Arquitectura:** Clean Architecture en `2.FEATURES/SILPLAY` (`Data`, `Domain` y `Presentation`).
- **Hosting:** Vercel.

## Requisitos

- Flutter 3.24 o superior.
- Chrome para la versión web, o un emulador o dispositivo Android.

## Instalación y ejecución

```powershell
git clone https://github.com/FabricioRCP/playsil.git
cd playsil
flutter pub get
flutter run -d chrome
```

No necesita claves ni variables de entorno: las preguntas están en `lib/2.FEATURES/SILPLAY/Data/datasources/Local_Datasource/question_local_datasource.dart`.

## Pruebas

El proyecto no tiene pruebas automatizadas. Para revisar el código:

```powershell
flutter analyze
```

## Estructura

| Carpeta | Contenido |
|---|---|
| `lib/1.CONFIG` | Constantes, errores, utilidades (categorías) y tema |
| `lib/2.FEATURES/SILPLAY/Data` | Banco de preguntas local y modelos |
| `lib/2.FEATURES/SILPLAY/Domain` | Entidades (pregunta) |
| `lib/2.FEATURES/SILPLAY/Presentation` | Cubits y vistas: inicio, juego, perfil, tienda, cuenta |
| `lib/0.ARCHIVOS_BORRADOR` | Borradores que la app no usa |
| `assets` | Fuentes, íconos e imágenes de las preguntas |
| `build/web` | Web ya compilada, la que publica Vercel |
| `docs/notas-de-desarrollo.md` | Notas y pendientes del desarrollo |

## Despliegue

Vercel publica la carpeta `build/web` en cada push a `main`. Por eso es la única parte de `build/` que se versiona. Para actualizar la web:

```powershell
flutter build web --release
git add build/web
git commit -m "Actualiza la web"
git push
```

Para generar el APK de Android usa `flutter build apk --release`.

## Autor

**Fabricio Ricapa** · [GitHub @FabricioRCP](https://github.com/FabricioRCP)
