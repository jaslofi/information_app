import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:information_app/config/helpers/auth_helpers.dart';
import 'package:information_app/core/theme/app_colors.dart';
import 'package:information_app/presentation/providers/auth_controller.dart';
import 'package:information_app/presentation/widgets/custom/auth_custom/custom_body_sign.dart';
import 'package:information_app/presentation/widgets/custom/auth_custom/custom_button_sign.dart';
import 'package:information_app/presentation/widgets/custom/auth_custom/custom_login_button.dart';
import 'package:information_app/presentation/widgets/custom/auth_custom/custom_text_form_field.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class SignInView extends ConsumerStatefulWidget {
  const SignInView({super.key});

  @override
  ConsumerState<SignInView> createState() => _SignInViewState();
}

class _SignInViewState extends ConsumerState<SignInView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;

    await ref
        .read(authControllerProvider.notifier)
        .login(_emailController.text.trim(), _passwordController.text);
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
            //   height: size.height * 0.22,
            //   child: UnDraw(
            //     illustration: UnDrawIllustration.my_app,
            //     color: Colors.white,
            //   ),
            // ),
            SvgPicture.asset('assets/frisbee.svg', width: 80, height: 80),
            SizedBox(height: size.height * 0.025),
            Text(
              'Iniciar sesión',
              style: TextStyle(
                color: Colors.white,
                fontSize: size.width * 0.075,
                fontWeight: FontWeight.bold,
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
                return null;
              },
            ),
            SizedBox(height: size.height * 0.016),
            CustomTextFormField(
              hintText: 'Contraseña',
              icon: Icon(Icons.lock_outline),
              isLoading: !isLoading,
              controller: _passwordController,
              obscureText: true,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Ingresa tu contraseña';
                }
                return null;
              },
            ),
            SizedBox(height: size.height * 0.010),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                    style: ButtonStyle(
                      padding: WidgetStateProperty.all(EdgeInsets.zero),
                      minimumSize: WidgetStateProperty.all(Size.zero),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    onPressed: isLoading ? null : () => context.push('/resetPass'),
                    child: const Text(
                      '¿Olvidaste tú contraseña?',
                      style: TextStyle(
                        color: Colors.white,
                        decoration: TextDecoration.underline,
                        decorationColor: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
            ),
            SizedBox(height: size.height * 0.035),
            isLoading
                ? LoadingAnimationWidget.threeArchedCircle(
                    color: Colors.white,
                    size: 35,
                  )
                : CustomButtonSign(onPressed: _submit, label: 'INICIAR SESIÓN'),
            SizedBox(height: size.height * 0.035),

            Row(
              children: [
                Expanded(
                  child: Divider(
                    color: Colors.white,
                    thickness: 1,
                    indent: 15,
                    endIndent: 12,
                    radius: BorderRadius.circular(30),
                  ),
                ),
                Icon(Icons.circle, color: Colors.white, size: 7),
                Expanded(
                  child: Divider(
                    color: Colors.white,
                    thickness: 1,
                    indent: 15,
                    endIndent: 12,
                    radius: BorderRadius.circular(30),
                  ),
                ),
              ],
            ),
            SizedBox(height: size.height * 0.025),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomLoginButton(
                  width: (size.width - 48) * 0.3,
                height: size.height * 0.065,
                  icon: Icons.email_outlined,
                ),
                CustomLoginButton(
                  width: (size.width - 48) * 0.3,
                height: size.height * 0.065,
                  icon: Icons.security_outlined,
                ),
                CustomLoginButton(
                  width: (size.width - 48) * 0.3,
                height: size.height * 0.065,
                  icon: Icons.fingerprint,
                ),
              ],
            ),
            SizedBox(height: size.height * 0.04),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '¿No tienes cuenta? ',
                  style: TextStyle(color: Colors.white),
                ),
                TextButton(
                  style: ButtonStyle(
                    padding: WidgetStateProperty.all(EdgeInsets.zero),
                    minimumSize: WidgetStateProperty.all(Size.zero),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  onPressed: isLoading ? null : () => context.push('/signup'),
                  child: const Text(
                    'Regístrate aquí',
                    style: TextStyle(
                      color: Colors.white,
                      decoration: TextDecoration.underline,
                      decorationColor: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: size.height * 0.04),
          ],
        ),
      ),
    );
  }
}
