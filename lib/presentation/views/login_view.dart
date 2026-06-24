import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 650),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

   @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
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
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: size.height * 0.2),
              SvgPicture.asset('assets/frisbee.svg', width: 80, height: 80),
              Text(
                'ULTIMATE FRISBEE',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: size.height * 0.15),
              Text(
                'Welcome Back',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: size.height * 0.03),
              OutlinedButton(
                style: ButtonStyle(
                  minimumSize: WidgetStateProperty.all(
                    Size(size.width * 0.8, 50),
                  ),
                  foregroundColor: WidgetStateProperty.all(Colors.white),
                  side: WidgetStateProperty.all(
                    BorderSide(
                      color: Colors.white.withValues(alpha: 0.5),
                      width: 1,
                    ),
                  ),
                ),
                onPressed: () {
                  context.push('/signin');
                  //_showBottomSheetSignIn(context);
                },
                child: Text(
                  'SIGN IN',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(height: size.height * 0.03),
              OutlinedButton(
                style: ButtonStyle(
                  minimumSize: WidgetStateProperty.all(
                    Size(size.width * 0.8, 50),
                  ),
                  foregroundColor: WidgetStateProperty.all(Colors.black),
                  backgroundColor: WidgetStateProperty.all(Colors.white),
                ),
                onPressed: () {
                  //_showBottomSheetSignUp(context, isLoading);
                  context.push('/signup');
                },
                child: Text(
                  'SIGN UP',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

}
