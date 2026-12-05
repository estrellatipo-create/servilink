
class Trabajador {
  final int? id;
  final String nombre;
  final String telefono;
  final String especialidad;
  final String direccion;
  final String descripcion;

  Trabajador({
    this.id,
    required this.nombre,
    required this.telefono,
    required this.especialidad,
    required this.direccion,
    required this.descripcion,
  });

  // Convertir los datos en un mapa para SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'telefono': telefono,
      'especialidad': especialidad,
      'direccion': direccion,
      'descripcion': descripcion,
    };
  }

  // Recuperar un trabajador desde SQLite
  factory Trabajador.fromMap(Map<String, dynamic> map) {
    return Trabajador(
      id: map['id'] as int?,
      nombre: map['nombre'] as String,
      telefono: map['telefono'] as String,
      especialidad: map['especialidad'] as String,
      direccion: map['direccion'] as String,
      descripcion: map['descripcion'] as String,
    );
  }
}
