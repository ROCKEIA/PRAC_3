/// Modelo de datos que representa un ejercicio individual.
/// Un ejercicio es una actividad específica que forma parte de un entrenamiento ([Item]).
class Ejercicio {
  /// Nombre o descripción del ejercicio (ej: "Sentadillas", "Dominadas").
  final String nombre;
  
  /// Instrucciones o pasos para realizar el ejercicio (ej: "3 series de 12 repeticiones").
  final String pasos;
  
  /// URL de una imagen o vídeo del ejercicio (puede ser null si no hay media).
  final String? imagen;

  Ejercicio({
    required this.nombre,
    required this.pasos,
    this.imagen,
  });

  /// Construye un [Ejercicio] desde un mapa JSON.
  factory Ejercicio.fromJson(Map<String, dynamic> json) {
    return Ejercicio(
      nombre: json['name'] ?? '',
      pasos: json['steps'] ?? '',
      imagen: json['image'],
    );
  }

  /// Convierte este [Ejercicio] a un mapa JSON.
  Map<String, dynamic> toJson() {
    return {
      'name': nombre,
      'steps': pasos,
      'image': imagen,
    };
  }
}
