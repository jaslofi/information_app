import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PlayersScreen extends StatelessWidget {
  const PlayersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xffB82A52), // Rojo vino claro/rosado
            Color(0xff911C3A), // Tu rojo vino original
            Color(0xff5E1A38), // Morado-vino intermedio
            Color(0xff2C1736), // Tu morado oscuro original
          ],
        ),
      ),
      child: Column(
        children: [
          SizedBox(height: size.height * 0.05),
          // Buscador
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                margin: EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: .15),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: .4),
                    width: 0.7,
                  ),
                ),
                child: TextField(
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Buscar jugador...',
                    hintStyle: TextStyle(
                      color: Colors.white.withValues(alpha: .6),
                    ),
                    prefixIcon: Icon(
                      Icons.search,
                      color: Colors.white.withValues(alpha: .8),
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                  ),
                ),
              ),
            ),
          ),
          // ListView con Expanded
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.only(bottom: 80),
              itemCount: 7,
              itemBuilder: (context, index) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Container(
                      margin: EdgeInsets.all(7),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: .15),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: .4),
                          width: 0.7,
                        ),
                      ),
                      child: Material(
                        color: Colors.transparent,
    borderRadius: BorderRadius.circular(16),
                        child: ListTile(
                          onTap: () {
                            context.push('/player');
                          },
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          leading: Container(
                            padding: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: .3),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(Icons.person,size: 40),
                          ),
                          trailing: Icon(Icons.arrow_forward_ios),
                          textColor: Colors.white,
                          iconColor: Colors.white,
                          title: Text('Joseph Augusto Salas Libreros'),
                          subtitle: Text('Cortador'),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
