import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  String _formatDate(DateTime? value) {
    if (value == null) return 'N/D';
    return value.toLocal().toString();
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser!;
    final metadata = user.metadata;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bienvenido'),
        actions: [
          IconButton(
            tooltip: 'Cerrar sesión',
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              // AuthStateChanges en main redirige a LoginPage automáticamente.
            },
          ),
        ],
      ),
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Sesión activa', style: TextStyle(fontSize: 18)),
                const SizedBox(height: 8),
                Text('UID: ${user.uid}'),
                if (user.email != null) Text('Email: ${user.email}'),
                const SizedBox(height: 8),
                Text(
                  user.emailVerified
                      ? 'Correo verificado ✅'
                      : 'Correo no verificado.',
                ),
                const SizedBox(height: 8),
                Text('Creada: ${_formatDate(metadata.creationTime)}'),
                Text('Último inicio: ${_formatDate(metadata.lastSignInTime)}'),
                const SizedBox(height: 12),
                if (!user.emailVerified)
                  ElevatedButton(
                    onPressed: () async {
                      await user.sendEmailVerification();
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Correo de verificación enviado.'),
                        ),
                      );
                    },
                    child: const Text('Enviar verificación'),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
