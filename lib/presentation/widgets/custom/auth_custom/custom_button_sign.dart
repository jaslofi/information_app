import 'package:flutter/material.dart';
import 'package:information_app/core/theme/app_colors.dart';

class CustomButtonSign extends StatelessWidget {
  final void Function()? onPressed;
  final String label;
  const CustomButtonSign({super.key, this.onPressed, required this.label});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return OutlinedButton(
      onPressed: onPressed,
      style: ButtonStyle(
        side: WidgetStateProperty.all(BorderSide(color: Colors.transparent)),
        minimumSize: WidgetStateProperty.all(Size(size.width * 0.8, 50)),
        backgroundColor: WidgetStateProperty.all(Colors.white),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: AppColors.authGradientEnd,
        ),
      ),
    );
  }
}
