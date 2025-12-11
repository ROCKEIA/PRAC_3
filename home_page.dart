import 'package:flutter/material.dart';

import 'views/list_view.dart';

/// Pantalla principal/inicio de la aplicación.
/// Muestra una imagen de fondo motivacional y un botón para acceder al listado de entrenamientos.
class MiPagina extends StatelessWidget {
  const MiPagina({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(
              "https://www.hola.com/horizon/landscape/4e04aa3a4df7-ejercicios-objetivo-t.jpg?im=Resize=(640),type=downsize",
            ),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: ElevatedButton(
            /// Al pulsar el botón, navega a la pantalla de listado de entrenamientos.
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ListadoItemsPage()),
              );
            },
            child: const Text("ACCESO A ENTRENAMIENTOS"),
          ),
        ),
      ),
    );
  }
}