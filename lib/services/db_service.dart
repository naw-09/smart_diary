import 'package:smart_diary/models/post.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBService {
  static Database? _db;

  static Future<Database> getDB() async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  static Future<Database> _initDB() async {
    String path = join(await getDatabasesPath(), 'sharenest.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE posts(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            content TEXT,
            image_path TEXT,
            created_at TEXT
          )
        ''');
      },
    );
  }

  static Future<int> insertPost(Post post) async {
    final db = await getDB();
    return await db.insert('posts', post.toMap());
  }

  static Future<List<Post>> getPosts() async {
    final db = await getDB();
    final maps = await db.query('posts', orderBy: 'created_at DESC');
    return List.generate(maps.length, (i) => Post.fromMap(maps[i]));
  }

  static Future<int> updatePost(Post post) async {
    final db = await getDB();
    return await db.update(
      'posts',
      post.toMap(),
      where: 'id = ?',
      whereArgs: [post.id],
    );
  }

  static Future<int> deletePost(int id) async {
    final db = await getDB();
    return await db.delete('posts', where: 'id = ?', whereArgs: [id]);
  }
}
