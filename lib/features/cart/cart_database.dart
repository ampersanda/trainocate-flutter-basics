import 'dart:convert';

import 'package:sqflite/sqflite.dart';
import 'package:teaching/models/product.dart';

class CartDatabase {
  CartDatabase({this.path = 'cart.db'});

  final String path;
  Future<Database>? _database;

  Future<Database> get database => _database ??= openDatabase(
    path,
    version: 1,
    onCreate: (db, version) async {
      await db.execute("""
    CREATE TABLE cart_items (
      product_id INTEGER PRIMARY KEY,
      product_json TEXT NOT NULL,
      quantity INTEGER NOT NULL CHECK (quantity > 0)
    )
  """);
    },
  );

  Future<Map<Product, int>> loadCart() async {
    final db = await database;
    final rows = await db.query('cart_items');

    return {
      for (final row in rows)
        Product.fromJson(
          jsonDecode(row['product_json'] as String) as Map<String, dynamic>,
        ): row['quantity'] as int,
    };
  }

  Future<void> saveCart(Map<Product, int> cart) async {
    final db = await database;

    await db.transaction((txn) async {
      await txn.delete('cart_items');

      final batch = txn.batch();

      for (final entry in cart.entries) {
        batch.insert('cart_items', {
          'product_id': entry.key.id,
          'product_json': jsonEncode(entry.key.toJson()),
          'quantity': entry.value,
        });
      }
      await batch.commit(noResult: true);
    });
  }
}
