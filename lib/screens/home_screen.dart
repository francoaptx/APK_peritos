// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:verificacion_peritos/screens/scanner_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Verificación de Peritos')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Imagen de cabecera
            Image.asset(
              'assets/images/header.jpg',
              height: 150,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 24),
            // Texto instructivo
            const Text(
              'Bienvenido a la aplicación de Verificación de Peritos, Traductores e Intérpretes del Órgano Judicial.\n\n'
              'INSTRUCCIONES DE USO\n'
              '1. Debe realizar el escaneo del QR de la credencial del funcionario.\n'
              '2. Será redirigido a la sección de Verificación, donde se valida la credencial con los datos del funcionario.\n'
              '3. De ahí puede volver a realizar un nuevo escaneo.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
            const Spacer(),
            // Botón de escaneo
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ScannerScreen()),
                  );
                },
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Text('Iniciar Escaneo', style: TextStyle(fontSize: 18)),
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}