class Ejercicio {
  final String nombre;   // Nombre del ejercicio
  final String pasos;    // Pasos o repeticiones a realizar
  final String? imagen;  // Imagen opcional del ejercicio

  Ejercicio({
    required this.nombre,
    required this.pasos,
    this.imagen,
  });

  // Método para crear un Ejercicio desde un JSON
  factory Ejercicio.fromJson(Map<String, dynamic> json) {
    return Ejercicio(
      nombre: json['name'] ?? '',
      pasos: json['steps'] ?? '',
      imagen: json['image'], // puede ser null
    );
  }

  // Método para convertir a JSON (opcional, útil si guardas datos)
  Map<String, dynamic> toJson() {
    return {
      'name': nombre,
      'steps': pasos,
      'image': imagen,
    };
  }
}
