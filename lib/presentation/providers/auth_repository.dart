import 'package:firebase_auth/firebase_auth.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'auth_repository.g.dart';

class AuthRepository {
  final FirebaseAuth _auth;

  AuthRepository(this._auth);

  Stream<User?> authStateChanges() => _auth.authStateChanges();

  Future<UserCredential> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      return await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    }
  }

// Dentro de tu clase AuthRepository
Future<UserCredential> signUpWithEmailAndPassword({
  required String email, 
  required String password,
  required String name, // Añadimos el parámetro del nombre
}) async {
  try {
    final userCredential = await _auth.createUserWithEmailAndPassword(
      email: email, 
      password: password,
    );

    // Si el usuario se creó con éxito, actualizamos su nombre en su perfil de Firebase
    if (userCredential.user != null) {
      await userCredential.user!.updateDisplayName(name);
      // Forzamos un refresco para que los providers se enteren del cambio de nombre
      await userCredential.user!.reload();
    }

    return userCredential;
  } on FirebaseAuthException catch (e) {
    throw _handleAuthException(e);
  }
}

Future<void> sendPasswordResetEmail(String email) async {
  try {
    await _auth.sendPasswordResetEmail(email: email);
  } on FirebaseAuthException catch (e) {
    throw _handleAuthException(e);
  }
}

  Future<void> signOut() => _auth.signOut();

  String _handleAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'No existe ningún usuario con este correo.';
      case 'wrong-password':
        return 'Contraseña incorrecta.';
      case 'invalid-email':
        return 'El formato del correo no es válido.';
      case 'user-disabled':
        return 'Este usuario ha sido deshabilitado.';
      case 'email-already-in-use':
        return 'Este correo ya está registrado por otro usuario.';
      case 'weak-password':
        return 'La contraseña es muy débil (mínimo 6 caracteres).';
      default:
        return 'Ocurrió un error inesperado: ${e.message}';
    }
  }
}

@riverpod
AuthRepository authRepository(Ref ref) {
  return AuthRepository(FirebaseAuth.instance);
}

@riverpod
Stream<User?> authState(Ref ref) {
  return ref.watch(authRepositoryProvider).authStateChanges();
}

