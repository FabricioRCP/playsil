import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/cubit_monedas/monedas_cubit.dart';
import '../../bloc/cubit_tokens/tokens_cubit.dart';
import '../../bloc/cubit_vidas/vidas_cubit.dart';
import '../../bloc/powers_cubits/power_idea_cubir.dart';
import '../../bloc/powers_cubits/power_skip_cubit.dart';
import '../../bloc/powers_cubits/power_time_cubit.dart';
import 'components/tienda_item_component.dart';

List<TiendaItem> obtenerProductos(BuildContext context) {
  return [
    // ❤️ Corazones con MONEDAS
    TiendaItem(
      nombre: "1 Corazón",
      descripcion: "Recupera 1 vida extra",
      icono: "❤️",
      precio: 50,
      tipoMoneda: "monedas",
      comprar: () {
        if (context.read<MonedasCubit>().state >= 50) {
          context.read<MonedasCubit>().disminuir(50);
          context.read<VidasCubit>().incrementar(1);
        }
      },
    ),
    TiendaItem(
      nombre: "3 Corazones",
      descripcion: "Paquete de 3 vidas extra",
      icono: "❤️",
      precio: 130, // un pequeño descuento
      tipoMoneda: "monedas",
      comprar: () {
        if (context.read<MonedasCubit>().state >= 130) {
          context.read<MonedasCubit>().disminuir(130);
          context.read<VidasCubit>().incrementar(3);
        }
      },
    ),
    TiendaItem(
      nombre: "5 Corazones",
      descripcion: "Paquete de 5 vidas extra",
      icono: "❤️",
      precio: 200, // más descuento
      tipoMoneda: "monedas",
      comprar: () {
        if (context.read<MonedasCubit>().state >= 200) {
          context.read<MonedasCubit>().disminuir(200);
          context.read<VidasCubit>().incrementar(5);
        }
      },
    ),

    // ❤️ Corazones con TOKENS
    TiendaItem(
      nombre: "3 Corazones",
      descripcion: "Compra 3 vidas con tokens",
      icono: "❤️",
      precio: 2,
      tipoMoneda: "tokens",
      comprar: () {
        if (context.read<TokensCubit>().state >= 2) {
          context.read<TokensCubit>().disminuir(2);
          context.read<VidasCubit>().incrementar(3);
        }
      },
    ),

    // ⏳ Poder de Tiempo
    TiendaItem(
      nombre: "Poder de Tiempo",
      descripcion: "Añade +10 segundos",
      icono: "⏳",
      precio: 80,
      tipoMoneda: "monedas",
      comprar: () {
        if (context.read<MonedasCubit>().state >= 80) {
          context.read<MonedasCubit>().disminuir(80);
          context.read<PowerTimeCubit>().comprar(1);
        }
      },
    ),
    TiendaItem(
      nombre: "Poder de Tiempo",
      descripcion: "Compra con tokens",
      icono: "⏳",
      precio: 1,
      tipoMoneda: "tokens",
      comprar: () {
        if (context.read<TokensCubit>().state >= 1) {
          context.read<TokensCubit>().disminuir(1);
          context.read<PowerTimeCubit>().comprar(1);
        }
      },
    ),

    // ⏭️ Skip
    TiendaItem(
      nombre: "Skip",
      descripcion: "Salta una pregunta",
      icono: "⏭️",
      precio: 100,
      tipoMoneda: "monedas",
      comprar: () {
        if (context.read<MonedasCubit>().state >= 100) {
          context.read<MonedasCubit>().disminuir(100);
          context.read<PowerSkipCubit>().comprar(1);
        }
      },
    ),

    // 💡 Idea
    TiendaItem(
      nombre: "Idea",
      descripcion: "Muestra una pista útil",
      icono: "💡",
      precio: 120,
      tipoMoneda: "monedas",
      comprar: () {
        if (context.read<MonedasCubit>().state >= 120) {
          context.read<MonedasCubit>().disminuir(120);
          context.read<PowerIdeaCubit>().comprar(1);
        }
      },
    ),
  ];
}

class StoreView extends StatefulWidget {
  const StoreView({super.key});

  @override
  State<StoreView> createState() => _StoreViewState();
}

class _StoreViewState extends State<StoreView> with TickerProviderStateMixin {
  late AnimationController _saldoController;
  late Animation<Offset> _saldoOffset;
  late Animation<double> _saldoOpacity;

  late AnimationController _gridController;
  late Animation<Offset> _gridOffset;
  late Animation<double> _gridOpacity;

  @override
  void initState() {
    super.initState();

    // Animación para el saldo
    _saldoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _saldoOffset = Tween<Offset>(
      begin: const Offset(0, -0.2), // entra desde arriba
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _saldoController, curve: Curves.easeOut));
    _saldoOpacity = CurvedAnimation(parent: _saldoController, curve: Curves.easeIn);

    // Animación para la grilla de productos
    _gridController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _gridOffset = Tween<Offset>(
      begin: const Offset(0, 0.1), // entra desde abajo
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _gridController, curve: Curves.easeOut));
    _gridOpacity = CurvedAnimation(parent: _gridController, curve: Curves.easeIn);

    // Ejecutar animaciones al iniciar
    Future.delayed(const Duration(milliseconds: 200), () {
      _saldoController.forward();
      _gridController.forward();
    });
  }

  @override
  void dispose() {
    _saldoController.dispose();
    _gridController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final productos = obtenerProductos(context);

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text("Tienda"),
        centerTitle: true,
        backgroundColor: Colors.purple,
      ),
      body: Column(
        children: [
          SlideTransition(
            position: _saldoOffset,
            child: FadeTransition(
              opacity: _saldoOpacity,
              child: _buildSaldo(context),
            ),
          ),
          Expanded(
            child: SlideTransition(
              position: _gridOffset,
              child: FadeTransition(
                opacity: _gridOpacity,
                child: GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, // 2 columnas
                    childAspectRatio: 0.85,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemCount: productos.length,
                  itemBuilder: (context, index) {
                    final producto = productos[index];
                    return _buildProductoCard(context, producto);
                  },
                ),
              ),
            ),
          ),
          const SizedBox(height: 60),
        ],
      ),
    );
  }

  Widget _buildSaldo(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.monetization_on, color: Colors.amber, size: 28),
              const SizedBox(width: 6),
              BlocBuilder<MonedasCubit, int>(
                builder: (context, monedas) {
                  return Text(
                    "$monedas monedas",
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  );
                },
              ),
              const SizedBox(width: 20),
              const Icon(Icons.token, color: Colors.cyan, size: 28),
              const SizedBox(width: 6),
              BlocBuilder<TokensCubit, int>(
                builder: (context, tokens) {
                  return Text(
                    "$tokens tokens",
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProductoCard(BuildContext context, TiendaItem producto) {
    final ValueNotifier<bool> isPressed = ValueNotifier(false);

    return ValueListenableBuilder<bool>(
      valueListenable: isPressed,
      builder: (context, pressed, child) {
        return GestureDetector(
          onTapDown: (_) => isPressed.value = true,
          onTapUp: (_) {
            isPressed.value = false;
            producto.comprar();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Compraste ${producto.nombre}")),
            );
          },
          onTapCancel: () => isPressed.value = false,
          child: AnimatedScale(
            scale: pressed ? 0.95 : 1.0,
            duration: const Duration(milliseconds: 150),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.purple, Colors.blue],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: pressed ? Colors.white.withOpacity(0.5) : Colors.black26,
                    blurRadius: pressed ? 12 : 6,
                    offset: const Offset(2, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(producto.icono, style: const TextStyle(fontSize: 48)),
                  const SizedBox(height: 8),
                  Text(
                    producto.nombre,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    child: Text(
                      producto.descripcion,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      "${producto.precio} ${producto.tipoMoneda}",
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
