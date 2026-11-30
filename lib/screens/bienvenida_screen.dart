
import 'package:flutter/material.dart';
import 'inicio_screen.dart';

class BienvenidaScreen extends StatelessWidget {
  const BienvenidaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          color: Color(0xFF102A43),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const SizedBox(height: 25),

                // TITULO
                const Text(
                  'LOS CEO DE NVIDIA',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 8),

                // SUBTITULO
                const Text(
                  'Donaciones y Voluntariado',
                  style: TextStyle(
                    fontSize: 18,
                    color: Color(0xFFB9DDF5),
                  ),
                ),

                const SizedBox(height: 25),

                // IMAGEN
                Image.asset(
                  'assets/images/Bienvenida.png',
                  height: 190,
                  fit: BoxFit.contain,
                ),

                const SizedBox(height: 25),

                // INTEGRANTES
                const Text(
                  'INTEGRANTES',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 15),

                // Nombres del grupo
                ...[
                  'Camacho Flores Juan Pablo    CI 12862284',
                  'Nombre del integrante 2',
                  'Nombre del integrante 3',
                  'Nombre del integrante 4',
                  'Nombre del integrante 5',
                  'Nombre del integrante 6',
                ].map((nombre) {
                  return Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1C4261),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      nombre,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                  );
                }),

                const SizedBox(height: 20),

                // BOTON INGRESAR
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const InicioScreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF102A43),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'INGRESAR',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

