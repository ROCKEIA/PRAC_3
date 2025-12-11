import '../models/item.dart';
import '../models/ejercicio.dart';

/// Lista de datos de ejemplo con entrenamientos predefinidos.
/// En producción, estos datos provendrían de una API o base de datos local.
/// Formato: cada [Item] tiene un ID único, título, descripción, imagen y lista de [Ejercicio]s.
List<Item> items = [
  Item(
    id: 1,
    titulo: 'Entrenamiento de Piernas',
    descripcion: 'Rutina completa para fortalecer piernas y glúteos.',
    imagenUrl: 'https://www.deportesaludable.com/wp-content/uploads/2021/01/entrenamiento-piernas-e1610219839561.jpg',
    ejercicios: [
      Ejercicio(nombre: "Sentadillas", pasos: "3 series de 12 repeticiones", imagen: null),
      Ejercicio(nombre: "Zancadas", pasos: "3 series de 10 por pierna", imagen: null),
      Ejercicio(nombre: "Elevación de talones", pasos: "3 series de 15 repeticiones", imagen: null),
    ],
  ),
  Item(
    id: 2,
    titulo: 'Entrenamiento de Espalda',
    descripcion: 'Ejercicios para mejorar la postura y la fuerza.',
    imagenUrl: 'https://tse3.mm.bing.net/th/id/OIP.qcnwYnGSqY76QtCu-ShCuwHaEK?cb=ucfimg2ucfimg=1&rs=1&pid=ImgDetMain&o=7&rm=3',
    ejercicios: [
      Ejercicio(nombre: "Dominadas", pasos: "3 series al fallo", imagen: null),
      Ejercicio(nombre: "Remo con mancuerna", pasos: "3 series de 12 repeticiones por lado", imagen: null),
    ],
  ),
  Item(
    id: 3,
    titulo: 'Cardio HIIT',
    descripcion: 'Entrenamiento intensivo para quemar calorías rápidamente.',
    imagenUrl: 'https://mejorconsalud.as.com/wp-content/uploads/2021/02/entrenamiento-hiit.jpg',
    ejercicios: [
      Ejercicio(nombre: "Burpees", pasos: "3 series de 15 repeticiones", imagen: null),
      Ejercicio(nombre: "Jumping Jacks", pasos: "3 series de 50 repeticiones", imagen: null),
    ],
  ),
  Item(
    id: 4,
    titulo: 'Estiramientos',
    descripcion: 'Mejora tu flexibilidad y evita lesiones.',
    imagenUrl: 'https://www.entrenamiento.com/wp-content/uploads/2017/08/estiramiento.jpg',
    ejercicios: [
      Ejercicio(nombre: "Estiramiento de piernas", pasos: "Mantener 30 segundos cada pierna", imagen: null),
      Ejercicio(nombre: "Estiramiento de espalda", pasos: "Mantener 30 segundos", imagen: null),
    ],
  ),
  Item(
    id: 5,
    titulo: 'Entrenamiento de Brazos',
    descripcion: 'Fortalece bíceps y tríceps.',
    imagenUrl: 'https://i.blogs.es/bca5a6/1366_2000/1366_2000.jpeg',
    ejercicios: [
      Ejercicio(nombre: "Curl de bíceps", pasos: "3 series de 12 repeticiones", imagen: null),
      Ejercicio(nombre: "Fondos de tríceps", pasos: "3 series de 15 repeticiones", imagen: null),
    ],
  ),
  Item(
    id: 6,
    titulo: 'Abdominales',
    descripcion: 'Ejercicios para marcar tu core.',
    imagenUrl: 'https://tse1.explicit.bing.net/th/id/OIP.7l3sprz33PGwZsJ3C0VvlAAAAA?cb=ucfimg2ucfimg=1&rs=1&pid=ImgDetMain&o=7&rm=3',
    ejercicios: [
      Ejercicio(nombre: "Crunches", pasos: "3 series de 20 repeticiones", imagen: null),
      Ejercicio(nombre: "Plancha", pasos: "3 series de 1 minuto", imagen: null),
    ],
  ),
];

