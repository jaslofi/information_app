import 'package:information_app/presentation/providers/auth_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'auth_controller.g.dart';

@riverpod
class AuthController extends _$AuthController {
  @override
  FutureOr<void> build() {}

  Future<bool> login(String email, String password) async {
    final repository = ref.read(authRepositoryProvider);

    state = const AsyncLoading();

    final result = await AsyncValue.guard(
      () => repository.signInWithEmailAndPassword(email, password),
    );

    if (ref.mounted) {
      state = result;
    }

    return !result.hasError;
  }

Future<bool> signUp({
  required String email, 
  required String password,
  required String name,
}) async {
  state = const AsyncLoading();

  // 1. Guardamos el resultado en una variable local sin alterar el "state" directamente todavía
  final result = await AsyncValue.guard(() => 
    ref.read(authRepositoryProvider).signUpWithEmailAndPassword(
      email: email,
      password: password,
      name: name,
    )
  );

  // 2. Verificamos si el provider sigue vivo en el árbol antes de asignarle el estado
  if (ref.mounted) {
    state = result;
  }

  // 3. Devolvemos si fue exitoso basándonos en la variable local
  return !result.hasError;
}

  Future<void> logout() async {
    state = const AsyncLoading();

    final result = await AsyncValue.guard(
      () => ref.read(authRepositoryProvider).signOut(),
    );

    if (ref.mounted) {
      state = result;
    }
  }

  // Dentro de tu clase AuthController

Future<bool> sendPasswordReset(String email) async {
  state = const AsyncLoading();

  final result = await AsyncValue.guard(
    () => ref.read(authRepositoryProvider).sendPasswordResetEmail(email),
  );

  // Verificamos si el provider sigue activo antes de actualizar el estado
  if (ref.mounted) {
    state = result;
  }

  return !result.hasError;
}

  void clearError() {
    state = const AsyncData(null);
  }
}
