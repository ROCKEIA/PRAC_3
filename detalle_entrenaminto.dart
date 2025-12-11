import 'package:flutter/material.dart';
import 'entrenamiento.dart';

class DetalleEntrenamiento extends StatelessWidget {
  final Entrenamiento entrenamiento;

  const DetalleEntrenamiento({super.key, required this.entrenamiento});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(entrenamiento.name),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [

            // ⭐ HERO ANIMATION
            Hero(
              tag: entrenamiento.name,
              child: Image.network(
                entrenamiento.image,
                height: 250,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                entrenamiento.name,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                entrenamiento.description,
                style: const TextStyle(
                  fontSize: 18,
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
