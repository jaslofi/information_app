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


class SignUpView extends ConsumerStatefulWidget {
  const SignUpView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _SignUpViewState();
}

class _SignUpViewState extends ConsumerState<SignUpView> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final success = await ref
        .read(authControllerProvider.notifier)
        .signUp(
          email: _emailController.text.trim(),
          password: _passwordController.text,
          name: _nameController.text.trim(),
        );

    if (success && mounted) {}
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
            // SizedBox(
            //   height: size.height * 0.20,
            //   child: UnDraw(
            //     illustration: UnDrawIllustration.forms,
            //     color: Colors.white,
            //   ),
            // ),
            SvgPicture.asset('assets/frisbee.svg', width: 80, height: 80),
            SizedBox(height: size.height * 0.015),
            Text(
              'Crear Cuenta',
              style: TextStyle(
                color: Colors.white,
                fontSize: size.width * 0.075,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextButton(
                  style: ButtonStyle(
                    padding: WidgetStateProperty.all(EdgeInsets.zero),
                    minimumSize: WidgetStateProperty.all(Size.zero),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  onPressed: isLoading ? null : () => context.push('/'),
                  child: const Text(
                    '¿Ya tengo una cuenta?',
                    style: TextStyle(
                      color: Colors.white,
                      decoration: TextDecoration.underline,
                      decorationColor: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            SizedBox(height: size.height * 0.025),
            CustomTextFormField(
              hintText: 'Nombre Completo',
              icon: Icon(Icons.person_outline),
              controller: _nameController,
              isLoading: !isLoading,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Por favor ingresa tú nombre';
                }
                return null;
              },
            ),
             SizedBox(height: size.height * 0.016),

            // --- Campo Correo ---
            CustomTextFormField(
              hintText: 'Correo Electrónico',
              icon: Icon(Icons.email_outlined),
              controller: _emailController,
              isLoading: !isLoading,
              keyboardType: TextInputType.emailAddress,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Ingresa un correo';
                }
                final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
                if (!emailRegex.hasMatch(value.trim())) {
                  return 'Ingresa un correo válido';
                }
                return null;
              },
            ),
             SizedBox(height: size.height * 0.016),

            // --- Campo Contraseña ---
            CustomTextFormField(
              hintText: 'Contraseña',
              icon: Icon(Icons.lock_outline),
              controller: _passwordController,
              obscureText: true,
              isLoading: !isLoading,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Ingresa una contraseña';
                }
                if (value.length < 6) {
                  return 'Debe tener al menos 6 caracteres';
                }
                return null;
              },
            ),
             SizedBox(height: size.height * 0.016),

            // --- Confirmar Contraseña ---
            CustomTextFormField(
              hintText: 'Confirmar Contraseña',
              icon: Icon(Icons.lock_outline),
              controller: _confirmPasswordController,
              obscureText: true,
              isLoading: !isLoading,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Confirma tu contraseña';
                }
                if (value != _passwordController.text) {
                  return 'Las contraseñas no coinciden';
                }
                return null;
              },
            ),
            SizedBox(height: size.height * 0.03),

            isLoading
                ? LoadingAnimationWidget.threeArchedCircle(
                    color: Colors.white,
                    size: 35,
                  )
                : CustomButtonSign(onPressed: _submit, label: 'REGISTRARSE'),
              
            SizedBox(height: size.height * 0.04),
          ],
        ),
      ),
    );
  }
}
