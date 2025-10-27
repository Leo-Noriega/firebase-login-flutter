import 'package:firebase_auth/firebase_auth.dart';

/// Maps Firebase auth exceptions to user-friendly Spanish messages.
String mapAuthErrorToMessage(Object error) {
  if (error is! FirebaseAuthException) {
    return 'Correo o contraseña inválidos.';
  }
  switch (error.code) {
    case 'invalid-email':
    case 'user-not-found':
    case 'wrong-password':
      return 'Correo o contraseña inválidos.';
    case 'user-disabled':
      return 'La cuenta está deshabilitada.';
    case 'too-many-requests':
      return 'Demasiados intentos. Intenta más tarde.';
    case 'network-request-failed':
      return 'Problema de red. Verifica tu conexión.';
  }
  return 'No se pudo iniciar sesión. Intenta de nuevo.';
}
