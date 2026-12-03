class Prenda {
  final int? id;
  final String nombre;
  final String descripcion;
  final String talla;
  final String ubicacion;
  final String imagenUrl;
  bool estaDisponible;

  Prenda({
    this.id,
    required this.nombre,
    required this.descripcion,
    required this.talla,
    required this.imagenUrl,
    this.ubicacion = 'Sin ubicación',
    this.estaDisponible = true,
  });

  Map<String, Object?> aMapa() => {
    if (id != null) 'id': id,
    'nombre': nombre,
    'descripcion': descripcion,
    'talla': talla,
    'ubicacion': ubicacion,
    'imagen_url': imagenUrl,
    'esta_disponible': estaDisponible ? 1 : 0,
  };

  factory Prenda.desdeMapa(Map<String, Object?> m) => Prenda(
    id: m['id'] as int?,
    nombre: m['nombre'] as String,
    descripcion: m['descripcion'] as String,
    talla: m['talla'] as String,
    ubicacion: (m['ubicacion'] as String?) ?? 'Sin ubicación',
    imagenUrl: m['imagen_url'] as String,
    estaDisponible: (m['esta_disponible'] as int) == 1,
  );
}
