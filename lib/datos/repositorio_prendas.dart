import 'package:sqflite/sqflite.dart';

import '../modelos/prenda.dart';

class RepositorioPrendas {
  final Database db;
  RepositorioPrendas(this.db);

  Future<List<Prenda>> listar() async {
    final filas = await db.query('prendas', orderBy: 'id DESC');
    return filas.map(Prenda.desdeMapa).toList();
  }

  Future<void> agregar(Prenda prenda) async {
    await db.insert('prendas', prenda.aMapa());
  }

  Future<void> actualizarEstado(int id, bool disponible) async {
    await db.update(
      'prendas',
      {'esta_disponible': disponible ? 1 : 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<void> sembrarEjemplos() async {
    if ((await listar()).isNotEmpty) return;

    final ejemplos = [
      Prenda(
        nombre: 'Chaqueta de mezclilla',
        descripcion: 'Me quedó un poco grande, está en muy buen estado.',
        talla: 'M',
        ubicacion: 'Centro, Celaya',
        imagenUrl: 'https://images.unsplash.com/photo-1576995853123-5a10305d93c0?q=80&w=500',
      ),
      Prenda(
        nombre: 'Blusa blanca',
        descripcion: 'La compré para una exposición pero ya no la uso.',
        talla: 'S',
        ubicacion: 'Villas del Sol, Celaya',
        imagenUrl: 'https://images.unsplash.com/photo-1598554747436-c9293d6a588f?q=80&w=500',
      ),
      Prenda(
        nombre: 'Pantalón de vestir',
        descripcion:
            'Pantalón negro para prácticas. Tiene un detalle en la basta.',
        talla: '32',
        ubicacion: 'Salamanca, Gto.',
        imagenUrl: 'https://images.unsplash.com/photo-1624378439575-d8705ad7ae80?q=80&w=500',
      ),
      Prenda(
        nombre: 'Sudadera con gorro',
        descripcion: 'Cómoda para el frío, la cambio porque tengo muchas.',
        talla: 'L',
        ubicacion: 'Comonfort, Gto.',
        imagenUrl: 'https://images.unsplash.com/photo-1556821840-3a63f95609a7?q=80&w=500',
      ),
    ];
    for (final p in ejemplos) {
      await agregar(p);
    }
  }
}
