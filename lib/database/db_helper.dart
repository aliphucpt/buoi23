import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/shoe.dart';

class DBHelper {
  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }

    _database = await initDatabase();

    return _database!;
  }

  static Future<Database> initDatabase() async {
    String path = join(
      await getDatabasesPath(),
      'shoe_store.db',
    );

    return await openDatabase(
      path,

      version: 1,

      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE cart(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            price REAL,
            image TEXT,
            quantity INTEGER
          )
        ''');
      },
    );
  }

  static Future<void> insertShoe(
      Shoe shoe) async {
    final db = await database;

    List<Map<String, dynamic>> existing =
    await db.query(
      'cart',
      where: 'name = ?',
      whereArgs: [shoe.name],
    );

    if (existing.isNotEmpty) {
      int quantity =
      existing.first['quantity'];

      await db.update(
        'cart',

        {
          'quantity': quantity + 1,
        },

        where: 'name = ?',
        whereArgs: [shoe.name],
      );
    } else {
      await db.insert(
        'cart',
        shoe.toMap(),
      );
    }
  }

  static Future<List<Shoe>> getCart() async {
    final db = await database;

    List<Map<String, dynamic>> maps =
    await db.query('cart');

    return List.generate(
      maps.length,
          (index) {
        return Shoe.fromMap(
          maps[index],
        );
      },
    );
  }

  static Future<void> deleteShoe(
      int id) async {
    final db = await database;

    await db.delete(
      'cart',

      where: 'id = ?',

      whereArgs: [id],
    );
  }
}