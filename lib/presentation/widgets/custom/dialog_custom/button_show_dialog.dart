import 'package:flutter/material.dart';

class ButtonShowDialog extends StatelessWidget {
  final Color? backgroundColor;
  final Color foregroundColor;
  final double? elevation;
  final BorderSide? side;
  final void Function()? onPressed;
  final String label;
  final FontWeight? fontWeight;
  const ButtonShowDialog({
    super.key,
    this.backgroundColor,
    required this.foregroundColor,
    this.elevation,
    this.side,
    this.onPressed,
    required this.label,
    this.fontWeight
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        padding: EdgeInsets.symmetric(vertical: 14),
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        elevation: elevation,
        side: side ?? BorderSide.none,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      onPressed: onPressed,
      child: Text(
        label,
        style: TextStyle(fontWeight: fontWeight, fontSize: 15),
      ),
    );
  }
}
