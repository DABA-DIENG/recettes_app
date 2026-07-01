import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'recettes.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final path = join(await getDatabasesPath(), 'recettes.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE recettes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nom TEXT NOT NULL,
        description TEXT,
        prix REAL,
        etapes TEXT,
        image TEXT,
        ingredients TEXT
      )
    ''');

    final initial = [
      {
        'nom': 'Burger Classic',
        'description': 'Un burger juteux avec steak haché maison et légumes frais',
        'prix': 3500.0,
        'etapes': 'Préparation burger...',
        'image': 'assets/burger.jpeg',
        'ingredients': 'Pain, Steak, Fromage'
      },
      {
        'nom': 'Pizza Margherita',
        'description': 'Pizza italienne classique',
        'prix': 4500.0,
        'etapes': 'Préparation pizza...',
        'image': 'assets/pizza.jpeg',
        'ingredients': 'Pâte, Tomate, Mozzarella'
      },
      {
        'nom': 'Salade Niçoise',
        'description': 'Salade méditerranéenne',
        'prix': 2500.0,
        'etapes': 'Préparation salade...',
        'image': 'assets/salade.jpeg',
        'ingredients': 'Salade, Thon, Œufs'
      },
    ];

    for (final r in initial) {
      await db.insert('recettes', r);
    }
  }

  // =========================
  // READ
  // =========================
  Future<List<Recette>> getAllRecettes() async {
    final db = await database;
    final maps = await db.query('recettes', orderBy: 'id ASC');
    return maps.map((m) => Recette.fromMap(m)).toList();
  }

  // =========================
  // CREATE
  // =========================
  Future<int> insertRecette(Recette r) async {
    final db = await database;
    final map = r.toMap()..remove('id');
    return await db.insert('recettes', map);
  }

  // =========================
  // UPDATE (FIXED)
  // =========================
  Future<void> updateRecette(Recette r) async {
    final db = await database;
    await db.update(
      'recettes',
      r.toMap(),
      where: 'id = ?',
      whereArgs: [r.id],
    );
  }

  // =========================
  // DELETE (FIXED)
  // =========================
  Future<void> deleteRecette(int id) async {
    final db = await database;
    await db.delete(
      'recettes',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}