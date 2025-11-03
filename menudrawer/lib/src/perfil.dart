import 'package:flutter/material.dart';
import 'inicio.dart';
import 'notificacion.dart';

class PerfilPage extends StatelessWidget {
  const PerfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFBEA), // 🌼 Fondo pastel amarillo claro
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFFFFE38C), // Amarillo pastel suave
        title: const Text(
          'Perfil de Usuario',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF7A6E41),
          ),
        ),
        centerTitle: true,
      ),
      body: ScrollConfiguration(
        behavior: ScrollConfiguration.of(context).copyWith(
          scrollbars: false, // ❌ Quita la scrollbar
          overscroll: false, // opcional: quita efecto de rebote
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // 🌞 Cabecera con avatar centrado
              Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  Container(
                    height: 160,
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(25)),
                      gradient: LinearGradient(
                        colors: [
                          Color(0xFFFFE38C),
                          Color(0xFFFFF1B5),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: -50, // el avatar se superpone ligeramente
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 12,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: const CircleAvatar(
                        radius: 60,
                        backgroundImage: AssetImage(
                            "/SRC/flutter/examples/CuartoA/menudrawer/images/mujer.jpg"),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 70), // espacio para el avatar

              // 🌸 Nombre y correo
              const Text(
                'Camila Vivas',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF7A6E41),
                ),
              ),
              const SizedBox(height: 5),
              const Text(
                'clg.vivas@yavirac.edu.ec',
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
              const SizedBox(height: 25),

              // 🌼 Tarjeta de información personal
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                elevation: 6,
                color: const Color(0xFFFFF8D6), // fondo crema
                shadowColor: Colors.black12,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: const [
                      ListTile(
                        leading: Icon(Icons.phone, color: Color(0xFFB7A96D)),
                        title: Text('Teléfono'),
                        subtitle: Text('+593 9834678921'),
                      ),
                      Divider(),
                      ListTile(
                        leading:
                            Icon(Icons.location_on, color: Color(0xFFB7A96D)),
                        title: Text('Ubicación'),
                        subtitle: Text('Quito, Ecuador'),
                      ),
                      Divider(),
                      ListTile(
                        leading: Icon(Icons.work, color: Color(0xFFB7A96D)),
                        title: Text('Ocupación'),
                        subtitle: Text('Estudiante de Desarrollo de Software'),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // 🧁 Botones de acción (editar / ajustes)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _actionButton(
                    icon: Icons.edit,
                    label: 'Editar',
                    color: const Color(0xFFFACD60),
                    textColor: const Color(0xFF5A4A1F),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Editar perfil')),
                      );
                    },
                  ),
                  _actionButton(
                    icon: Icons.settings,
                    label: 'Ajustes',
                    color: const Color(0xFFFFE89E),
                    textColor: const Color(0xFF5A4A1F),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text('Configuraciones abiertas')),
                      );
                    },
                  ),
                ],
              ),

              const SizedBox(height: 40),

              // 🚪 Navegación inferior (Atrás / Siguiente)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _navButton(
                    label: 'Atrás',
                    color: const Color(0xFFE4C666),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const InicioPage(),
                        ),
                      );
                    },
                  ),
                  const SizedBox(width: 20),
                  _navButton(
                    label: 'Siguiente',
                    color: const Color(0xFFF9D67A),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const NotificacionPage(),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🧩 Botón de acción (editar / ajustes)
  Widget _actionButton({
    required IconData icon,
    required String label,
    required Color color,
    required Color textColor,
    required VoidCallback onTap,
  }) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        elevation: 4,
      ),
      onPressed: onTap,
      icon: Icon(icon, size: 22, color: textColor),
      label: Text(
        label,
        style: TextStyle(fontSize: 16, color: textColor),
      ),
    );
  }

  // 🧭 Botón de navegación (atrás / siguiente)
  Widget _navButton({
    required String label,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 14),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        elevation: 4,
      ),
      onPressed: onPressed,
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFF5A4A1F),
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
