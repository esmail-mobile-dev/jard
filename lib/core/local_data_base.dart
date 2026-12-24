import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB("dintest.db");
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
      onOpen: (db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE Category (
        id TEXT PRIMARY KEY,
        name TEXT,
        creatAt TEXT
      )
    ''');
    await db.execute('''
      CREATE TABLE Products (
        id TEXT PRIMARY KEY,
        categoryID TEXT,
        barcode TEXT UNIQUE,
        name TEXT,
        purechasePrice REAL,
        sellingPrice REAL,
        quantity REAL,
        productUnit TEXT,
        picesPerCarton REAL,
        creatAt TEXT,
        updateAT TEXT
        FOREIGN KEY (categoryID) REFERENCES Category(id) ON DELETE CASCADE ON UPDATE CASCADE 

      )
    ''');
    await db.execute('''
      CREATE TABLE Sales (
        id TEXT PRIMARY KEY,
        totalAmount REAL,
        updateAT TEXT
      )
    ''');
    await db.execute('''
      CREATE TABLE SaleItem (
        id TEXT PRIMARY KEY,
        saleID TEXT,
        productID TEXT,
        productName TEXT,
        quantity REAL,
        unitPrice REAL,
        subTotal REAL
      )
    ''');
  }

  Future<int> insert(String table, Map<String, dynamic> row) async {
    final db = await instance.database;
    return await db.insert(
      table,
      row,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Map<String, dynamic>>> queryAll(String table) async {
    final db = await instance.database;
    return await db.query(table);
  }

  Future<int> update(String table, Map<String, dynamic> row, String id) async {
    final db = await instance.database;
    return await db.update(table, row, where: 'id = ?', whereArgs: [id]);
  }

  Future<int> delete(String table, String id) async {
    final db = await instance.database;
    return await db.delete(table, where: 'id = ?', whereArgs: [id]);
  }

  Future<void> close() async {
    if (_database != null) {
      await _database!.close();
      _database = null;
    }
  }

  Future<void> deleteDatabaseFile() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'dintest.db');

    if (_database != null) {
      await _database!.close();
      _database = null;
    }

    await deleteDatabase(path);
  }
}
