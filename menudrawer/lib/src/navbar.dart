import 'package:flutter/material.dart';
import 'package:menudrawer/src/inicio.dart';
import 'package:menudrawer/src/notificacion.dart';
import 'package:menudrawer/src/perfil.dart';
import 'package:menudrawer/src/siguiente.dart';

class Navbar extends StatelessWidget {
  const Navbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          UserAccountsDrawerHeader(
            accountName: const Text("Camila Vivas"),
            accountEmail: const Text("clg.vivas@yavirac.edu.ec"),
            currentAccountPicture: CircleAvatar(
              child: ClipOval(
                child: Image.asset(
                  "/SRC/flutter/examples/CuartoA/menudrawer/images/mujer.jpg", // ✅ Ruta correcta dentro de assets
                  fit: BoxFit.cover,
                  width: 90,
                  height: 90,
                ),
              ),
            ),
            decoration: const BoxDecoration(
              color: Color.fromARGB(255, 122, 195, 238),
              image: DecorationImage(
                image: AssetImage(
                  "/SRC/flutter/examples/CuartoA/menudrawer/images/fondo.2.jpg",
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text("Inicio"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const InicioPage()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text("Perfil"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const PerfilPage()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.notifications),
            title: const Text("Notificaciones"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NotificacionPage(),
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.arrow_forward),
            title: const Text("Siguiente"),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SiguientePage()),
              );
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.exit_to_app),
            title: const Text("Cerrar sesión"),
            onTap: () {
              Navigator.pop(context); // Cierra el Drawer
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('Sesión cerrada')));
            },
          ),
        ],
      ),
    );
  }
}
