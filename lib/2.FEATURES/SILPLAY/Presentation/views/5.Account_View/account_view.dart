// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../1.CONFIG/Core/constants/app_constants.dart';
import '../../bloc/cubit_theme/theme_cubit.dart';
import '../../bloc/cubit_username/username_cubit.dart';
import '../../widgets/app_text.dart';
import 'components/account_item.dart';
import 'components/data_settings_component.dart';
import 'components/views/views.dart';

class AccountView extends StatelessWidget {
  const AccountView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Configura tu cuenta"),
        centerTitle: true,
        backgroundColor: Colors.purple,
        automaticallyImplyLeading: false,
      ),
      // extendBody: true,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),

              //* 📸 Usuario: Foto + Nombre.
              ListTile(
                leading: Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: const DecorationImage(
                      image: AssetImage('assets/images/perfil_cat.png'),
                      fit: BoxFit.contain,
                    ),
                    color: AppConstants.primaryColor.withOpacity(0.2),
                  ),
                ),
                title: AppText(
                  text: context.watch<UsernameCubit>().state,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                subtitle: const AppText(
                  text: "Configura tu cuenta",
                  color: Color(0xff7C7C7C),
                  fontWeight: FontWeight.normal,
                  fontSize: 16,
                ),
              ),

              const Divider(thickness: 1),

              //* 🌙 Tema Oscuro/Claro.
              BlocBuilder<ThemeCubit, bool>(
                builder: (context, isDarkMode) {
                  return ListTile(
                    title: Text(
                      isDarkMode ? 'Modo Oscuro' : 'Modo Claro',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: isDarkMode ? Colors.white : Colors.black,
                      ),
                    ),
                    leading: Icon(
                      isDarkMode ? Icons.dark_mode : Icons.light_mode,
                      color: isDarkMode ? Colors.white : Colors.black,
                    ),
                    trailing: Switch(
                      value: isDarkMode,
                      onChanged: (value) => context.read<ThemeCubit>().toggleTheme(),
                    ),
                  );
                },
              ),

              const Divider(thickness: 1),

              //* 📋 Opciones de Cuenta.
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: accountItems.length,
                itemBuilder: (context, index) {
                  final item = accountItems[index];

                  return Column(
                    children: [
                      ListTile(
                        onTap: () => _getFuction(id: item.id, context: context),
                        leading: SvgPicture.asset(
                          item.iconPath,
                          width: 25,
                          height: 25,
                          colorFilter: ColorFilter.mode(
                            context.watch<ThemeCubit>().state ? Colors.white : Colors.black,
                            BlendMode.srcIn,
                          ),
                        ),
                        title: Text(
                          item.label,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        subtitle: Text(
                          item.subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        trailing: const Icon(Icons.arrow_forward_ios),
                      ),
                      const Divider(thickness: 1),
                    ],
                  );
                },
              ),
              const SizedBox(height: 15),

              //* 🆔 Version de la App y ID.
              versionAppAndId(),
              const SizedBox(height: 15),

              //* 🧠 Mensaje Final Creditos.
              finalMessage(),
            ],
          ),
        ),
      ),
    );
  }

  void _getFuction({
    required int id,
    required BuildContext context,
  }) {
    switch (id) {
      case 1:
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return CuestionesFrecuentesView(
            categoryName: 'Preguntas Frecuentes',
            categoryDescription:
                'Encueentra información esencial sobre San Ignacio, detalles para planificar tu llegada y consejos.',
            cuestiones: preguntasFrecuentes,
          );
        }));
        break;

      case 2:
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return CuestionesFrecuentesView(
            categoryName: 'Política de Privacidad',
            categoryDescription:
                'Tu privacidad es importante para nosotros. En esta sección te explicamos cómo recopilamos, usamos y protegemos tus datos.',
            cuestiones: politicasDePrivacidad,
          );
        }));
        break;

      case 3:
        Navigator.push(context, MaterialPageRoute(builder: (context) {
          return AcercaDeLosIntegrantesView(
            categoryName: 'Acerca de los Integrantes',
            categoryDescription:
                'Este proyecto fue posible gracias al esfuerzo y dedicación de un equipo multidisciplinario. ¡Conoce a las mentes detrás de la idea!',
            integrantes: integrantesDelEquipo,
          );
        }));
        break;

      case 4:
        validationMessajeDialog(
          context: context,
          title: "¿Te gusta lo que hacemos?",
          message:
              "Este proyecto sobre San Ignacio esta hecho con mucho esfuerzo y dedicación. Si deseas apoyarnos, puedes invitarnos un cafecito. ¡Cada aporte cuenta!",
          buttonText: "Invitar un café",
          onPressed: () {
            Navigator.pop(context);
            final url = Uri.parse("https://ko-fi.com/silfyproject");
            launchUrl(url, mode: LaunchMode.externalApplication);
          },
        );
        break;

      default:
        break;
    }
  }

  Future<dynamic> validationMessajeDialog({
    required BuildContext context,
    required String title,
    required String message,
    required String buttonText,
    required VoidCallback onPressed,
  }) {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cerrar"),
            ),
            TextButton(
              onPressed: onPressed,
              child: Text(
                buttonText,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget versionAppAndId() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          "Versión de la aplicación: 1.3.0\nID:72818492",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color(0xff686868),
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget finalMessage() {
    return const Column(
      children: [
        Text(
          // "With 💙 for all Perú",
          "With 💚 for all San Ignacio",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 30),
      ],
    );
  }
}
