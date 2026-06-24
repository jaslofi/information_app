import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:stylish_bottom_bar/stylish_bottom_bar.dart';

class CustomBottomNavigation extends StatelessWidget {
  final int currentIndex;

  const CustomBottomNavigation({super.key, required this.currentIndex});

  void onItemTapped(BuildContext context, int index) {
    context.go('/home/$index');
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Capa de fondo que rellena las esquinas con el mismo gradiente del DashboardScreen
        Positioned.fill(
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight, 
                colors: [
                  Color(0xff471334), // Izquierda - rojo vino (más claro/rojizo)
                   // Centro - morado-vino intermedio
                  Color(0xff2C1736), // Derecha - morado oscuro
                ],
              ),
            ),
          ),
        ),
        // Bottom navigation bar con esquinas redondeadas
        ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(30),
            topRight: Radius.circular(30),
          ),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xff5E1A38), // Morado-vino
                  Color(0xff2C1736), // Morado oscuro
                ],
              ),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
              border: Border(
                top: BorderSide(
                  color: Colors.white.withValues(alpha: .3),
                  width: 2,
                ),
                left: BorderSide(
                  color: Colors.white.withValues(alpha: .3),
                  width: 2,
                ),
                right: BorderSide(
                  color: Colors.white.withValues(alpha: .3),
                  width: 2,
                ),
                bottom: BorderSide.none, // Sin borde inferior
              ),
            ),
            child: StylishBottomBar(
          backgroundColor:
              Colors.transparent, // Transparente para ver el degradado
          elevation: 0, // Sin sombra
          borderRadius:
              BorderRadius.zero, // Sin bordes internos del StylishBottomBar
          option: AnimatedBarOptions(
            // Animación del contenedor de la barra
            //barAnimation: BarAnimation.liquid,

            // Estilo de animación de los iconos
            iconStyle: IconStyle.animated,

            // Tamaño de los iconos
            iconSize: 32,

            // Opacidad del efecto de fondo
            opacity: 0.3,

            // Padding interno
            padding: const EdgeInsets.symmetric(vertical: 8),
          ),
          items: [
            BottomBarItem(
              icon: const Icon(Icons.dashboard_customize_outlined),
              selectedIcon: const Icon(Icons.dashboard_customize),
              title: const Text('Dashboard'),
              selectedColor: Colors.white,
              unSelectedColor: Colors.white.withValues(alpha: .5),
            ),
            BottomBarItem(
              icon: const Icon(Icons.people_alt_outlined),
              selectedIcon: const Icon(Icons.people_alt),
              title: const Text('Jugadores'),
              selectedColor: Colors.white,
              unSelectedColor: Colors.white.withValues(alpha: .5),
            ),
            BottomBarItem(
              icon: const Icon(Icons.payment_outlined),
              selectedIcon: const Icon(Icons.payment),
              title: const Text('Cobros'),
              selectedColor: Colors.white,
              unSelectedColor: Colors.white.withValues(alpha: .5),
            ),
          ],
          hasNotch: true,
          currentIndex: currentIndex,
          onTap: (index) => onItemTapped(context, index),
        ),
          ),
        ),
      ],
    );
  }
}
