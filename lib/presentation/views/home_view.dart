import 'package:flutter/material.dart';
import 'package:information_app/presentation/screens/home_screen.dart';
import 'package:information_app/presentation/screens/players_screen.dart';
import 'package:information_app/presentation/widgets/custom/auth_custom/custom_bottom_navigation.dart';
import 'package:information_app/presentation/widgets/custom/custom_drawer.dart';

class HomeView extends StatelessWidget {
  static final scaffoldKey = GlobalKey<ScaffoldState>();
  final int pageIndex;
  HomeView({super.key, required this.pageIndex});

  final viewRoutes = <Widget>[
    HomeScreen(),
    //DashboardScreen(),
    PlayersScreen(),
    Placeholder(),
  ];

  @override
  Widget build(BuildContext context) {
   
    return Scaffold(
      key: scaffoldKey,
      //extendBody: true,  // El body se extiende detrás del bottom navigation bar
      drawer: CustomDrawer(),
      body: Stack(
        children: viewRoutes.asMap().entries.map((entry) {
          return AnimatedOpacity(
            duration: const Duration(milliseconds: 500),
            opacity: entry.key == pageIndex ? 1.0 : 0.0, //fade suave
            child: IgnorePointer(
              ignoring:
                  entry.key !=
                  pageIndex, //deshabilita interacción en ocultos
              child: entry.value,
            ),
          );
        }).toList(),
      ),
      bottomNavigationBar: CustomBottomNavigation(currentIndex: pageIndex),
    );
  }
}


