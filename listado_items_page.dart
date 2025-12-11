import 'package:flutter/material.dart';
import '../models/item.dart';
import 'detalle_item_page.dart';

class ListadoItemsPageOld extends StatelessWidget {
  final List<Item> items;

  const ListadoItemsPageOld({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Entrenamientos")),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return GestureDetector(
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
              elevation: 5,
              child: Row(
                children: [
                  Hero(
                    tag: "item-hero-${item.id}",
                    child: Image.network(
                      item.imagenUrl,
                      width: 120,
                      height: 120,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      item.titulo,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}