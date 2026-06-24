import 'dart:ui';

import 'package:flutter/material.dart';

class CustomCardDashboard extends StatelessWidget {
  final Size size;
  final Icon icon;
  final String info;
  final String amount;
  final double width; 
  final double height;
  const CustomCardDashboard({
    super.key,
    required this.size,
    required this.icon,
    required this.info, 
    required this.amount, 
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: Colors.white.withValues(
              alpha: .15,
            ), // Blanco muy transparente (15%)
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: Colors.white.withValues(alpha: .4), // Borde más visible
              width: 0.7,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: EdgeInsets.all(6),
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(
                        alpha: .3,
                      ), // Negro semi-transparente
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: icon,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 11),
                    child: Text(
                      info,
                      style: TextStyle(
                        color: Colors.white, // Texto blanco
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              Container(
                margin: EdgeInsets.all(6),
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(
                    alpha: .3,
                  ), // Negro semi-transparente
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  amount,
                  style: TextStyle(
                    color: Colors.white, // Texto blanco
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
