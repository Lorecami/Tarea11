import 'package:flutter/material.dart';
import 'notificacion.dart';
import 'inicio.dart';

class SiguientePage extends StatelessWidget {
  const SiguientePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 🌸 Fondo rosa palo suave
      backgroundColor: const Color(0xFFFDEEEF),
      appBar: AppBar(
        backgroundColor: const Color(0xFFE6A4B4), // Rosa palo elegante
        title: const Text(
          'Pantalla Final',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: 1.2,
          ),
        ),
        centerTitle: true,
        elevation: 2,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 🌷 Círculo decorativo con imagen
              Container(
                width: 130,
                height: 130,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFFF7C5CC), // Rosa más claro para el borde
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 6,
                      offset: Offset(2, 4),
                    ),
                  ],
                  image: DecorationImage(
                    image: AssetImage('/SRC/flutter/examples/CuartoA/menudrawer/images/bay.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // 💫 Texto principal
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 25),
                child: Text(
                  '¡Has llegado a la pantalla final!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF6D4C5C), // Marrón rosado
                  ),
                ),
              ),

              const SizedBox(height: 10),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 30),
                child: Text(
                  'Desde aquí puedes volver a las notificaciones o regresar al inicio.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFF8C6A73),
                  ),
                ),
              ),

              const SizedBox(height: 50),

              // 🌸 Fila de botones combinados
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Botón Atrás
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFF7C5CC),
                      padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                      elevation: 3,
                    ),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const NotificacionPage(),
                        ),
                      );
                    },
                    child: const Text(
                      'Atrás',
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF6D4C5C),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(width: 30),

                  // Botón Siguiente
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFE6A4B4),
                      padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                      elevation: 3,
                    ),
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const InicioPage(),
                        ),
                        (route) => false,
                      );
                    },
                    child: const Text(
                      'Inicio',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
