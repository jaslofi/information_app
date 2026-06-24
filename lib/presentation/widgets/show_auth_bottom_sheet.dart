import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:information_app/presentation/providers/auth_controller.dart';

void showAuthBottomSheet({
  required BuildContext context,
  required AnimationController animationController,
  required TextEditingController emailController,
  required TextEditingController passwordController,
  required String buttonLabel,
  required double height,
  required Future<bool> Function(WidgetRef ref, String email, String password)
  onSubmit,
}) {
  showModalBottomSheet(
    context: context,
    transitionAnimationController: animationController,
    isScrollControlled: true,
    showDragHandle: true,
    enableDrag: true,
    backgroundColor: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadiusGeometry.vertical(top: Radius.circular(30)),
    ),

    builder: (context) {
      return Consumer(
        builder: (context, ref, child) {
          final authState = ref.watch(authControllerProvider);
          final isLoading = authState.isLoading;
          final error = authState.hasError ? authState.error.toString() : null;

          return Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: Container(
              padding: EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Email', style: TextStyle(color: Color(0xffB82A52))),
                  CustomTextField(
                    isLoading: isLoading,
                    textController: emailController,
                    hintText: 'example@gmail.com',
                  ),
                  SizedBox(height: 16),

                  Text('Password', style: TextStyle(color: Colors.red)),
                  CustomTextField(
                    isLoading: isLoading,
                    textController: passwordController,
                    obscureText: true,
                    hintText: '•••••••',
                  ),
            
                  if (error != null) ...[
                    SizedBox(height: 16),
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.red.shade50,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.red.shade200),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.error_outline, color: Colors.red, size: 20),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              error,
                              style: TextStyle(
                                color: Colors.red.shade900,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
            
                  SizedBox(height: 32),
            
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF8B0000),
                        shape: StadiumBorder(),
                        padding: EdgeInsets.symmetric(vertical: 16),
                      ),
                      onPressed: isLoading
                          ? null
                          : () async {
                              final success = await onSubmit(
                                ref,
                                emailController.text.trim(),
                                passwordController.text,
                              );
                              if (success && context.mounted) {
                                ref.read(authControllerProvider.notifier).clearError();
                                Navigator.of(context).pop();
                              }
                            },
                      child: isLoading
                          ? SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.white,
                                ),
                              ),
                            )
                          : Text(
                              buttonLabel,
                              style: TextStyle(color: Colors.white),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

class CustomTextField extends StatelessWidget {
  final bool isLoading;
  final TextEditingController textController;
  final bool obscureText;
  final String hintText;

  const CustomTextField({
    super.key,
    required this.isLoading,
    required this.textController,
    this.obscureText = false,
    this.hintText = '',
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: textController,
      cursorColor: Color(0xffB82A52),
      obscureText: obscureText,
      enabled: !isLoading,
      decoration: InputDecoration(
        hintText: hintText,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xff911C3A)),
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xff911C3A), width: 2),
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),
    );
  }
}
