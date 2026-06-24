import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:ms_undraw/ms_undraw.dart';

class CanvasDesignView extends StatelessWidget {
  const CanvasDesignView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return  Scaffold(
      body: Stack(
          children: [
            _ImageBoxSuperior(size: size),
            _BoxInferior(),
        
            Positioned(
              top: size.height * 0.6,
              left: size.width * 0.1,
              child: SizedBox(
                width: size.width * 0.8,
                height: size.height * 0.4,
                child: Column(
                  children: [
                    SizedBox(
                      width: size.width * 0.7,
                      child: Text(
                        "Let's connect with each other",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          height: 1.2,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    SizedBox(height: size.height * 0.02),
                    SizedBox(
                      width: size.width * 0.7,
                      child: Text(
                        "a message is a discrete comunication intented by the source consumption",
                        style: TextStyle(color: Colors.white54, fontSize: 16),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    SizedBox(height: size.height * 0.02),
        
                    ElevatedButton.icon(
                      iconAlignment: IconAlignment.end,
                      onPressed: () {
                        context.go('/');
                      },
                      icon: Icon(Icons.keyboard_arrow_right_outlined),
                      label: Text("Let's start"),
                      style: ElevatedButton.styleFrom(
                        
                        backgroundColor: Color(0xfff85461), // Color de fondo
                        foregroundColor: Colors.white, // Color de texto e icono
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
      ),
    );
  }
}

class _ImageBoxSuperior extends StatelessWidget {
  const _ImageBoxSuperior({required this.size});

  final Size size;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: size.width * 0.1,
      top: size.height * 0.1,
      right: size.width * 0.1,
      child: SizedBox(
        height: size.height * 0.35,
        width: size.width * 0.8,
        child: UnDraw(
          illustration: UnDrawIllustration.mobile_testing,
          color: Color(0xff1a1e3e),
        ),
      ),
    );
  }
}

class _BoxInferior extends StatelessWidget {
  const _BoxInferior();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: double.infinity,
      width: double.infinity,
      child: CustomPaint(painter: _BoxPainter()),
    );
  }
}

class _BoxPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();

    paint.color = Color(0xff1a1e3e);
    paint.strokeWidth = 50;
    paint.style = PaintingStyle.fill;

    final path = Path();

    path.moveTo(0, size.height);
    path.lineTo(0, size.height * 0.6);
    path.quadraticBezierTo(
      0,
      size.height * 0.5,
      size.width * 0.2,
      size.height * 0.5,
    );

    path.lineTo(size.width * 0.8, size.height * 0.5);
    path.quadraticBezierTo(
      size.width,
      size.height * 0.5,
      size.width,
      size.height * 0.4,
    );
    path.lineTo(size.width, size.height);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
