
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/trabajador.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._init();

  static Database? _database;

  DatabaseService._init();

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, 'servilink.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDatabase,
    );
  }

  Future<void> _createDatabase(Database db, int version) async {
    await db.execute('''
      CREATE TABLE trabajadores (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre TEXT NOT NULL,
        telefono TEXT NOT NULL,
        especialidad TEXT NOT NULL,
        direccion TEXT NOT NULL,
        descripcion TEXT NOT NULL
      )
    ''');
  }

  // Registrar trabajador
  Future<int> insertarTrabajador(Trabajador trabajador) async {
    final db = await database;

    return await db.insert(
      'trabajadores',
      trabajador.toMap(),
    );
  }

  // Mostrar todos los trabajadores
  Future<List<Trabajador>> obtenerTrabajadores() async {
    final db = await database;

    final resultado = await db.query(
      'trabajadores',
      orderBy: 'nombre ASC',
    );

    return resultado.map((map) => Trabajador.fromMap(map)).toList();
  }

  // Actualizar trabajador
  Future<int> actualizarTrabajador(Trabajador trabajador) async {
    final db = await database;

    return await db.update(
      'trabajadores',
      trabajador.toMap(),
      where: 'id = ?',
      whereArgs: [trabajador.id],
    );
  }

  // Eliminar trabajador
  Future<int> eliminarTrabajador(int id) async {
    final db = await database;

    return await db.delete(
      'trabajadores',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
