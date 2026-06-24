import 'package:flutter/material.dart';

class CustomLoginButton extends StatelessWidget {
  final double width;
  final double height;
  final IconData icon;
  final VoidCallback? onPressed;
  const CustomLoginButton({
    super.key,
    required this.icon,
    required this.width,
    required this.height,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: EdgeInsets.all(10),
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white, width: 0.5),
        ),
        child: Icon(icon,color: Colors.white,size: 30,),
      ),
    );
  }
}