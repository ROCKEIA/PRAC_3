import 'ejercicio.dart';

/// Modelo de datos que representa un entrenamiento o rutina.
/// Contiene información básica del entrenamiento y una lista de ejercicios asociados.
class Item {
  /// Identificador único del entrenamiento (usado para búsquedas y persistencia).
  final int id;
  
  /// Nombre o título del entrenamiento (ej: "Entrenamiento de Piernas").
  final String titulo;
  
  /// Descripción breve de qué se logra con este entrenamiento.
  final String descripcion;
  
  /// URL de la imagen representativa del entrenamiento (se carga remotamente).
  final String imagenUrl;
  
  /// Lista de ejercicios individuales que componen este entrenamiento.
  final List<Ejercicio> ejercicios;

  Item({
    required this.id,
    required this.titulo,
    required this.descripcion,
    required this.imagenUrl,
    required this.ejercicios,
  });

  /// Construye un [Item] desde un mapa JSON (típicamente de una API REST).
  /// Convierte automáticamente la lista de ejercicios JSON a objetos [Ejercicio].
  factory Item.fromJson(Map<String, dynamic> json) {
    var ejerciciosJson = json['exercises'] as List? ?? [];
    List<Ejercicio> listaEjercicios =
        ejerciciosJson.map((e) => Ejercicio.fromJson(e)).toList();

    return Item(
      id: json['id'],
      titulo: json['name'] ?? '',
      descripcion: json['description'] ?? '',
      imagenUrl: json['image'] ?? '',
      ejercicios: listaEjercicios,
    );
  }

  /// Convierte este [Item] a un mapa JSON para guardar o enviar a un servidor.
  /// Útil para persistencia local o para APIs que aceptan JSON.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': titulo,
      'description': descripcion,
      'image': imagenUrl,
      'exercises': ejercicios.map((e) => e.toJson()).toList(),
    };
  }
  
  @override
  String toString() => 'Item(id: $id, titulo: $titulo)';
}
