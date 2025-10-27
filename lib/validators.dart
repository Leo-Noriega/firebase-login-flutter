class Validators {
  static String? email(String? value) {
    final input = (value ?? '').trim();
    final emailRx = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
    if (input.isEmpty) return 'El correo es obligatorio';
    if (!emailRx.hasMatch(input)) return 'Correo inválido';
    return null;
  }

  static String? password(String? value) {
    final input = value ?? '';
    if (input.length < 6) return 'Mínimo 6 caracteres';
    if (!RegExp(r'[A-Z]').hasMatch(input)) {
      return 'Incluye al menos una mayúscula';
    }
    if (!RegExp(r'[0-9]').hasMatch(input)) {
      return 'Incluye al menos un número';
    }
    return null;
  }
}
