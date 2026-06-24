import 'package:flutter/material.dart';

class CustomShowDialog {
  static Future<void> show({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String content,
    List<Widget>? actions,
  }) {
    return showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xff160B1B).withValues(alpha: 0.95),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: BorderSide(
            color: const Color(0xffB82A52).withValues(alpha: 0.2),
            width: 1,
          ),
        ),
        icon: Icon(icon, color: const Color(0xfff8c186), size: 70),
        title: Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 0.5,
          ),
        ),
        content: Text(
          content,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 16, color: Colors.white70),
        ),
        actionsOverflowAlignment: OverflowBarAlignment.center,
        actionsPadding: const EdgeInsets.only(
          left: 20, right: 20, bottom: 24, top: 12,
        ),
        actions: actions ?? [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cerrar', style: TextStyle(color: Color(0xfff8c186))),
          ),
        ],
      ),
    );
  }
}
