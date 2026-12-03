import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

class BaseDatos {
  static Database? _db;

  static Future<Database> abrir({String? ruta}) async {
    if (_db != null && ruta == null) return _db!;
    final destino = ruta ?? p.join(await getDatabasesPath(), 'ecocanje.db');

    final db = await openDatabase(
      destino,
      version: 2,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE prendas(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nombre TEXT NOT NULL,
            descripcion TEXT NOT NULL,
            talla TEXT NOT NULL,
            ubicacion TEXT NOT NULL DEFAULT 'Sin ubicación',
            imagen_url TEXT NOT NULL,
            esta_disponible INTEGER NOT NULL
          )
        ''');
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute(
            "ALTER TABLE prendas ADD COLUMN ubicacion TEXT NOT NULL DEFAULT 'Sin ubicación'",
          );
        }
      },
    );

    if (ruta == null) _db = db;
    return db;
  }
}
