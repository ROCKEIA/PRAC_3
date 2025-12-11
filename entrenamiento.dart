class Entrenamiento {
  final String name;
  final String image;
  final String description;

  Entrenamiento({
    required this.name,
    required this.image,
    required this.description,
  });

  factory Entrenamiento.fromJson(Map<String, dynamic> json) {
    return Entrenamiento(
      name: json['name'],
      image: json['image'],
      description: json['description'],
    );
  }
}
