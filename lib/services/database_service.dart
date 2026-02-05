import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../models/task.dart';

class DatabaseService {
  static Database? _db;
  static final DatabaseService instance = DatabaseService._constructor();

  final String _tasksTableName = "tasks";
  final String _tasksIdColumnName = "id";
  final String _tasksContentColumnName = "content";
  final String _tasksStatusColumnName = "status";
  final String _tasksPriorityColumnName = "priority";
  final String _tasksDateColumnName = "task_date";

  DatabaseService._constructor();

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await getDatabase();
    return _db!;
  }

  Future<Database> getDatabase() async {
    final databaseDirPath = await getDatabasesPath();
    final databasePath = join(databaseDirPath, "master_db.db");
    final database = await openDatabase(
      databasePath,
      version: 2,
      onCreate: (db, version) {
        db.execute('''
        CREATE TABLE $_tasksTableName (
        $_tasksIdColumnName INTEGER PRIMARY KEY,
        $_tasksContentColumnName TEXT NOT NULL,
        $_tasksStatusColumnName INTEGER NOT NULL,
        $_tasksPriorityColumnName TEXT NOT NULL,
        $_tasksDateColumnName TEXT NOT NULL
        )
        ''');
      },
      onUpgrade: (db, oldVersion, newVersion) {
        if (oldVersion < 2) {
          db.execute(
              'ALTER TABLE $_tasksTableName ADD COLUMN $_tasksPriorityColumnName TEXT DEFAULT "Medium"');
          db.execute(
              'ALTER TABLE $_tasksTableName ADD COLUMN $_tasksDateColumnName TEXT DEFAULT ""');
        }
      },
    );
    return database;
  }

  void addTask(String content, String priority, String taskDate) async {
    final db = await database;
    await db.insert(_tasksTableName, {
      _tasksContentColumnName: content,
      _tasksStatusColumnName: 0,
      _tasksPriorityColumnName: priority,
      _tasksDateColumnName: taskDate,
    });
  }

  Future<List<Task>> getTasks() async {
    final db = await database;
    final data = await db.query(_tasksTableName);
    List<Task> tasks = data
        .map(
          (e) => Task(
        id: e["id"] as int,
        status: e["status"] as int,
        content: e["content"] as String,
        priority: e["priority"] as String? ?? "Medium",
        taskDate: e["task_date"] as String? ?? "",
      ),
    )
        .toList();
    return tasks;
  }

  void updateTaskStatus(int id, int status) async {
    final db = await database;
    await db.update(
      _tasksTableName,
      {_tasksStatusColumnName: status},
      where: '$_tasksIdColumnName = ?',
      whereArgs: [id],
    );
  }

  void deleteTask(int id) async {
    final db = await database;
    await db.delete(
      _tasksTableName,
      where: '$_tasksIdColumnName = ?',
      whereArgs: [id],
    );
  }
}