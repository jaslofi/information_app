import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:information_app/presentation/providers/auth_controller.dart';
import 'package:information_app/presentation/providers/auth_repository.dart';
import 'package:information_app/presentation/widgets/custom/dialog_custom/button_show_dialog.dart';
import 'package:information_app/presentation/widgets/custom/dialog_custom/custom_show_dialog.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class CustomDrawer extends ConsumerWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final size = MediaQuery.of(context).size;
    final authState = ref.watch(authStateProvider);
    final user = authState.value;

    
    return Drawer(
      child: Container(
        padding: EdgeInsets.all(15),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xffB82A52),
              Color(0xff911C3A),
              Color(0xff5E1A38),
              Color(0xff2C1736),
            ],
          ),
        ),
        child: Column(
          children: [
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {},
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: 20,
                    backgroundImage: AssetImage('assets/no-image.png'),
                  ),
                ),
                Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: () {},
                    borderRadius: BorderRadius.circular(
                      100,
                    ), // Hace el efecto de clic circular
                    child: Container(
                      padding: const EdgeInsets.all(
                        2,
                      ), // <-- Controla el tamaño de la circunferencia aquí
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: const Icon(
                        Icons.more_vert,
                        color: Colors.white,
                        size: 20, // <-- Controla el tamaño del icono aquí
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                user?.displayName ?? "Usuario",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
            // Spacer(),
            SizedBox(height: 5),
            Divider(color: Colors.white, thickness: 0.4),
            Spacer(),
            Divider(color: Colors.white, thickness: 0.4),
            SizedBox(height: 5),
            OutlinedButton.icon(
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
              icon: const Icon(Icons.logout_outlined),
              onPressed: () {
                CustomShowDialog.show(
                  context: context,
                  icon: Icons.error_outline_outlined,
                  title: 'Cerrar Sesión',
                  content: '¿Está segur@ de cerrar la sesión?',
                  actions: [
                    Row(
                      children: [
                        Expanded(
                          child: ButtonShowDialog(
                            foregroundColor: Colors.white70,
                            side: BorderSide(
                              color: Colors.white.withValues(alpha: 0.3),
                              width: 1,
                            ),
                            onPressed: () => Navigator.pop(context, 'Cancel'),
                            label: 'Volver',
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: ButtonShowDialog(
                            foregroundColor: Colors.white,
                            backgroundColor: const Color(0xffB82A52),
                            elevation: 0,
                            onPressed: () async {
                              Navigator.pop(context);
                              showDialog(
                                context: context,
                                barrierDismissible: false,
                                barrierColor: Colors.black54,
                                builder: (_) => Center(
                                  child:
                                      LoadingAnimationWidget.threeArchedCircle(
                                        color: Colors.white,
                                        size: 45,
                                      ),
                                ),
                              );
                              await Future.delayed(const Duration(milliseconds: 900));
                              await ref
                                  .read(authControllerProvider.notifier)
                                  .logout();
                            },
                            label: 'Cerrar',
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
              label: Text(
                'Cerrar Sesión',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
