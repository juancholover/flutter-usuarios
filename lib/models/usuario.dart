class Usuario {
  final int? id;
  final String nombre;
  final String email;
  final int? edad;

  Usuario({this.id, required this.nombre, required this.email, this.edad});

  factory Usuario.fromJson(Map<String, dynamic> json) {
    return Usuario(
      id: json['id'] as int?,
      nombre: json['nombre'] as String? ?? '',
      email: json['email'] as String? ?? '',
      edad: json['edad'] != null ? (json['edad'] as num).toInt() : null,
    );
  }

  Map<String, dynamic> toJson() => {
    if (id != null) 'id': id,
    'nombre': nombre,
    'email': email,
    if (edad != null) 'edad': edad,
  };

  // Método para crear una copia con modificaciones
  Usuario copyWith({int? id, String? nombre, String? email, int? edad}) {
    return Usuario(
      id: id ?? this.id,
      nombre: nombre ?? this.nombre,
      email: email ?? this.email,
      edad: edad ?? this.edad,
    );
  }
}
