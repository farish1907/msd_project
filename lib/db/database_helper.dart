import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../model/food_diary.dart';

class DbHelper {
  static final DbHelper _instance = DbHelper._internal();
  factory DbHelper() => _instance;
  DbHelper._internal();

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await initDB();
    return _database!;
  }

  Future<Database> initDB() async {
    String path = join(await getDatabasesPath(), 'food_diary_simple.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        // Table 1: Food Diary
        await db.execute('''
          CREATE TABLE Diary (
            id INTEGER PRIMARY KEY AUTOINCREMENT, 
            caption TEXT, 
            imagePath TEXT
          )
        ''');

        // Table 2: User Profile (New)
        await db.execute('''
          CREATE TABLE UserProfile (
            id INTEGER PRIMARY KEY, 
            name TEXT, 
            age INTEGER
          )
        ''');

        // Table 3: BMI History
        await db.execute('''
          CREATE TABLE BMIHistory (
            id INTEGER PRIMARY KEY AUTOINCREMENT, 
            bmi REAL,
            value REAL, 
            status TEXT, 
            date TEXT
          )
        ''');
      },
    );
  }

  // --- DIARY METHODS ---
  Future<int> insertToDiary(FoodDiaryPost post) async {
    final db = await database;
    return await db.insert('Diary', post.toMap());
  }

  Future<List<FoodDiaryPost>> getDiary() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'Diary',
      orderBy: "id DESC",
    );
    return List.generate(maps.length, (i) => FoodDiaryPost.fromMap(maps[i]));
  }

  Future<void> deletePost(int id) async {
    final db = await database;
    await db.delete('Diary', where: 'id = ?', whereArgs: [id]);
  }

  // --- USER PROFILE METHODS ---

  // Saves or Updates the single user record (id: 1)
  Future<void> saveUser(String name, int age) async {
    final db = await database;
    await db.insert(
      'UserProfile',
      {'id': 1, 'name': name, 'age': age},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Retrieves the user record
  Future<Map<String, dynamic>?> getUser() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'UserProfile',
      where: 'id = 1',
    );
    if (maps.isNotEmpty) {
      return maps.first;
    }
    return null;
  }

  // Clears user data on Logout
  Future<void> clearUser() async {
    final db = await database;
    await db.delete('UserProfile', where: 'id = 1');
  }

  Future<void> saveBmiRecord(double value, String status) async {
    final db = await database;
    await db.insert('BmiHistory', {
      'value': value,
      'status': status,
      'date': DateTime.now().toString().split(' ')[0],
    });
  }

  Future<List<Map<String, dynamic>>> getBmiHistory() async {
    final db = await database;
    return await db.query('BmiHistory', orderBy: "id DESC");
  }
}
