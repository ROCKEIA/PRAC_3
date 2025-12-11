import 'package:flutter/material.dart';
import '../data/items_data.dart';
import '../models/item.dart';
import '../pages/detalle_item_page.dart';

/// Pantalla que muestra el listado de entrenamientos en formato de tarjetas.
/// Cada tarjeta contiene una imagen, título y descripción del entrenamiento.
/// Al tocar una tarjeta, muestra un mensaje indicando que el detalle llegará en la Fase 3.
class ListadoItemsPage extends StatelessWidget {
  const ListadoItemsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("SELECCIONA TU ENTRENAMIENTO"),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          /// Fondo: imagen remota que establece la ambientación visual.
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: NetworkImage(
                  "https://www.hola.com/horizon/landscape/4e04aa3a4df7-ejercicios-objetivo-t.jpg?im=Resize=(640),type=downsize",
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),

          /// Capa de oscurecimiento para mejorar legibilidad del texto sobre la imagen.
          Container(
            color: Colors.black.withValues(alpha: 0.4),
          ),

          /// Contenido principal: lista de entrenamientos con scroll dinámico.
          ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, index) {
              /// Obtiene el entrenamiento en la posición actual.
              Item item = items[index];

              return GestureDetector(
                /// Detecta el toque en la tarjeta y navega a la pantalla de detalle.
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetalleItemPage(item: item),
                    ),
                  );
                },
                child: Card(
                  margin: const EdgeInsets.all(12),
                  elevation: 8,
                    color: Colors.transparent,
                    shadowColor: const Color.fromARGB(255, 94, 56, 56).withValues(alpha: 0.5),
                  child: Row(
                    children: [
                      /// Sección de imagen: carga remota con indicador de carga y manejo de errores.
                      SizedBox(
                        width: 120,
                        height: 120,
                        child: Image.network(
                          item.imagenUrl,
                          fit: BoxFit.cover,
                          /// Muestra un spinner mientras se carga la imagen.
                          loadingBuilder: (context, child, loadingProgress) {
                            if (loadingProgress == null) return child;
                            return const Center(child: CircularProgressIndicator());
                          },
                          /// Si hay error al cargar, muestra icono de imagen rota.
                          errorBuilder: (context, error, stackTrace) =>
                              const Center(child: Icon(Icons.broken_image)),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                  item.titulo,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                  item.descripcion,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.white70,
                                  ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
