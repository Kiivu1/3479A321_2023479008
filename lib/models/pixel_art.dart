class PixelArt {
  final String id;
  final String authorId;
  final String title;
  final String description;
  final Map<String, dynamic> size; // {width: int, height: int}
  final List<String> palette;     // Lista de strings (ej: códigos hexadecimales de color)
  final String gridData;          // La matriz de colores serializada
  final DateTime createdAt;
  final DateTime lastModifiedAt;

  PixelArt({
    required this.id,
    required this.authorId,
    required this.title,
    required this.description,
    required this.size,
    required this.palette,
    required this.gridData,
    required this.createdAt,
    required this.lastModifiedAt,
  });

  // Método 1: Serialización (To JSON)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'authorId': authorId,
      'title': title,
      'description': description,
      'size': size,
      'palette': palette,
      'gridData': gridData,
      'createdAt': createdAt.toIso8601String(), // Convertir DateTime a String ISO 8601
      'lastModifiedAt': lastModifiedAt.toIso8601String(),
    };
  }

  // Método 2: Deserialización (From JSON)
  factory PixelArt.fromJson(Map<String, dynamic> json) {
    return PixelArt(
      id: json['id'] as String,
      authorId: json['authorId'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      size: json['size'] as Map<String, dynamic>,
      palette: List<String>.from(json['palette'] as List),
      gridData: json['gridData'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String), // Reconvertir String a DateTime
      lastModifiedAt: DateTime.parse(json['lastModifiedAt'] as String),
    );
  }
}