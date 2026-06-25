import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  DatabaseHelper._init();
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  // 🔥 INICIALIZAR BD (CHROME / WEB)
  Future<Database> _initDB() async {
    databaseFactory = databaseFactoryFfiWeb;

    return await openDatabase('app.db', version: 1, onCreate: _createDB);
  }

  // 🔥 CREAR TABLA
  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        username TEXT NOT NULL UNIQUE,
        email TEXT NOT NULL UNIQUE,
        password TEXT NOT NULL
      )
    ''');

    print("🟢 TABLA USERS CREADA EN CHROME");
  }

  // 🟢 REGISTRAR USUARIO
  Future<int> register(String user, String email, String pass) async {
    final db = await database;

    try {
      final id = await db.insert('users', {
        'username': user,
        'email': email,
        'password': pass,
      });

      print("\n===== 🟢 USUARIO REGISTRADO =====");
      print("ID: $id");
      print("USERNAME: $user");
      print("EMAIL: $email");
      print("PASSWORD: $pass");
      print("=================================\n");

      await mostrarUsuarios();

      return id;
    } catch (e) {
      print("❌ ERROR REGISTER: $e");
      return -1;
    }
  }

  // 🟢 LOGIN
  Future<Map<String, dynamic>?> login(String user, String pass) async {
    final db = await database;

    final result = await db.query(
      'users',
      where: 'username = ? AND password = ?',
      whereArgs: [user, pass],
    );

    if (result.isNotEmpty) {
      print("🟢 LOGIN EXITOSO: ${result.first}");
      return result.first;
    }

    print("🔴 LOGIN FALLIDO");
    return null;
  }

  // 🟢 OBTENER TODOS
  Future<List<Map<String, dynamic>>> getUsers() async {
    final db = await database;
    return await db.query('users');
  }

  // 🟡 OBTENER POR ID
  Future<Map<String, dynamic>?> getUserById(int id) async {
    final db = await database;

    final result = await db.query('users', where: 'id = ?', whereArgs: [id]);

    return result.isNotEmpty ? result.first : null;
  }

  // 🔵 ACTUALIZAR
  Future<int> updateUser(int id, String user, String email) async {
    final db = await database;

    final result = await db.update(
      'users',
      {'username': user, 'email': email},
      where: 'id = ?',
      whereArgs: [id],
    );

    print("🟡 USUARIO ACTUALIZADO ID: $id");

    await mostrarUsuarios();

    return result;
  }

  // 🔴 ELIMINAR
  Future<int> deleteUser(int id) async {
    final db = await database;

    final result = await db.delete('users', where: 'id = ?', whereArgs: [id]);

    print("🔴 USUARIO ELIMINADO ID: $id");

    await mostrarUsuarios();

    return result;
  }

  // 🧪 MOSTRAR USUARIOS
  Future<void> mostrarUsuarios() async {
    final usuarios = await getUsers();

    print("\n===== 📋 USUARIOS =====");

    if (usuarios.isEmpty) {
      print("No hay usuarios");
    }

    for (var u in usuarios) {
      print(u);
    }

    print("======================\n");
  }

  // 📍 RUTA (EN WEB ES VIRTUAL)
  Future<void> mostrarRutaDB() async {
    final db = await database;

    print("===== 📍 BD WEB =====");
    print(db.path);
    print("====================\n");
  }

  // 🧹 BORRAR TODO
  Future<void> eliminarTodos() async {
    final db = await database;

    await db.delete('users');

    print("🧹 TODO BORRADO");
  }
}
