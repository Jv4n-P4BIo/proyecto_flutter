
import 'package:flutter/material.dart';
import '../widgets/menu_inferior.dart';
import 'bienvenida_screen.dart';
import 'inicio_screen.dart';

class AyudaScreen extends StatelessWidget {
  const AyudaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),

      appBar: AppBar(
        backgroundColor: const Color(0xFF102A43),
        foregroundColor: Colors.white,
        title: const Text('Ayuda'),
        centerTitle: true,
      ),

      body: const Center(
        child: Text(
          'Sección de ayuda',
          style: TextStyle(
            fontSize: 22,
            color: Color(0xFF102A43),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      bottomNavigationBar: MenuInferior(
        indiceSeleccionado: 2,
        alSeleccionar: (indice) {
          if (indice == 0) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const BienvenidaScreen(),
              ),
            );
          }

          if (indice == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const InicioScreen(),
              ),
            );
          }
        },
      ),
    );
  }
}
