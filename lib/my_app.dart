import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '1.CONFIG/Theme/app_theme.dart';
import '2.FEATURES/SILPLAY/Presentation/bloc/bloc.dart';
import '2.FEATURES/SILPLAY/Presentation/bloc/cubit_store/store_cubit.dart';
import '2.FEATURES/SILPLAY/Presentation/views/splash_screen_view.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(lazy: false, create: (_) => ThemeCubit()),
        BlocProvider(lazy: false, create: (_) => MonedasCubit()),
        BlocProvider(lazy: false, create: (_) => VidasCubit()),
        BlocProvider(lazy: false, create: (_) => TokensCubit()),
        BlocProvider(lazy: false, create: (_) => PartidasJugadasCubit()),
        BlocProvider(lazy: false, create: (_) => PuntajeMaximoCubit()),
        BlocProvider(lazy: false, create: (_) => RespuestasCorrectasCubit()),
        BlocProvider(lazy: true, create: (_) => UsernameCubit()),
        BlocProvider(lazy: true, create: (_) => TotalPreguntasCubit()),
        BlocProvider(lazy: true, create: (_) => PowerIdeaCubit()),
        BlocProvider(lazy: true, create: (_) => PowerSkipCubit()),
        BlocProvider(lazy: true, create: (_) => PowerTimeCubit()),
        BlocProvider(
          create: (context) => StoreCubit(
            monedasCubit: context.read<MonedasCubit>(),
            tokensCubit: context.read<TokensCubit>(),
            vidasCubit: context.read<VidasCubit>(),
            ideaCubit: context.read<PowerIdeaCubit>(),
            skipCubit: context.read<PowerSkipCubit>(),
            timeCubit: context.read<PowerTimeCubit>(),
          ),
        ),
      ],
      child: BlocBuilder<ThemeCubit, bool>(
        builder: (context, isDarkTheme) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: "PLAYSIL",
            theme: isDarkTheme ? AppTheme.themeDark : AppTheme.themeLight,
            home: const SplashScreen(),
            // home: const HomeView(),
          );
        },
      ),
    );
  }
}
