import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:information_app/config/helpers/auth_helpers.dart';
import 'package:information_app/core/theme/app_colors.dart';
import 'package:information_app/presentation/providers/auth_controller.dart';
import 'package:information_app/presentation/widgets/custom/auth_custom/custom_body_sign.dart';
import 'package:information_app/presentation/widgets/custom/auth_custom/custom_button_sign.dart';
import 'package:information_app/presentation/widgets/custom/auth_custom/custom_text_form_field.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class ForgotPasswordView extends ConsumerStatefulWidget {
  const ForgotPasswordView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends ConsumerState<ForgotPasswordView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final success = await ref
        .read(authControllerProvider.notifier)
        .sendPasswordReset(_emailController.text.trim());

    if (success && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Enlace enviado. Por favor, revisa tu bandeja de entrada.',
          ),
          backgroundColor: Colors.green,
        ),
      );
      context.pop(); // Regresamos al Login
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final authState = ref.watch(authControllerProvider);
    final isLoading = authState.isLoading;

    AuthHelpers.listenAuthErrors(ref, context);

    return CustomBodySign(
      colors: AppColors.authGradientColors,
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset('assets/frisbee.svg', width: 80, height: 80),
            SizedBox(height: size.height * 0.025),
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(
                      alpha: .15,
                    ), // Blanco muy transparente (15%)
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: Colors.white.withValues(
                        alpha: .4,
                      ), // Borde más visible
                      width: 0.7,
                    ),
                  ),
                  child: const Text(
                    'Ingresa tu correo y te enviaremos un enlace para restablecer tu contraseña.',
                    textAlign: TextAlign.justify,
                    
                    style: TextStyle(fontSize: 14, color: Colors.white,height: 1.5, ),
                  ),
                ),
              ),
            ),
            SizedBox(height: size.height * 0.03),
            CustomTextFormField(
              hintText: 'Correo Electrónico',
              icon: Icon(Icons.email_outlined),
              isLoading: !isLoading,
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Ingresa tu correo';
                }
                final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
                if (!emailRegex.hasMatch(value.trim())) {
                  return 'Ingresa un correo válido';
                }
                return null;
              },
            ),
            SizedBox(height: size.height * 0.035),
            isLoading
                ? LoadingAnimationWidget.threeArchedCircle(
                    color: Colors.white,
                    size: 35,
                  )
                : CustomButtonSign(onPressed: _submit, label: 'ENVIAR ENLACE'),
          ],
        ),
      ),
    );
  }
}
