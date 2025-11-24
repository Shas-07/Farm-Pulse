import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'dart:convert';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._init();
  static Database? _database;
  
  DatabaseService._init();
  
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('farmpulse.db');
    return _database!;
  }
  
  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    
    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }
  
  Future<void> _createDB(Database db, int version) async {
    // Field Events Table
    await db.execute('''
      CREATE TABLE field_events (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        event_id TEXT UNIQUE,
        event_type TEXT NOT NULL,
        latitude REAL,
        longitude REAL,
        timestamp INTEGER NOT NULL,
        photo_path TEXT,
        motion_data TEXT,
        points_awarded INTEGER DEFAULT 0,
        synced INTEGER DEFAULT 0,
        created_at INTEGER NOT NULL
      )
    ''');
    
    // Points History Table
    await db.execute('''
      CREATE TABLE points_history (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        points_id TEXT UNIQUE,
        points INTEGER NOT NULL,
        reason TEXT NOT NULL,
        timestamp INTEGER NOT NULL,
        synced INTEGER DEFAULT 0
      )
    ''');
    
    // Sync Queue Table
    await db.execute('''
      CREATE TABLE sync_queue (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        action TEXT NOT NULL,
        data TEXT NOT NULL,
        created_at INTEGER NOT NULL
      )
    ''');
  }
  
  // Field Events
  Future<int> insertFieldEvent(Map<String, dynamic> event) async {
    final db = await database;
    return await db.insert('field_events', event);
  }
  
  Future<List<Map<String, dynamic>>> getUnsyncedEvents() async {
    final db = await database;
    return await db.query(
      'field_events',
      where: 'synced = ?',
      whereArgs: [0],
      orderBy: 'created_at ASC',
    );
  }
  
  Future<int> markEventAsSynced(String eventId) async {
    final db = await database;
    return await db.update(
      'field_events',
      {'synced': 1},
      where: 'event_id = ?',
      whereArgs: [eventId],
    );
  }
  
  // Points History
  Future<int> insertPointsHistory(Map<String, dynamic> points) async {
    final db = await database;
    return await db.insert('points_history', points);
  }
  
  Future<List<Map<String, dynamic>>> getPointsHistory({int? limit}) async {
    final db = await database;
    return await db.query(
      'points_history',
      orderBy: 'timestamp DESC',
      limit: limit,
    );
  }
  
  Future<int> getTotalPoints() async {
    final db = await database;
    final result = await db.rawQuery(
      'SELECT SUM(points) as total FROM points_history',
    );
    return result.first['total'] as int? ?? 0;
  }
  
  // Sync Queue
  Future<int> addToSyncQueue(String action, Map<String, dynamic> data) async {
    final db = await database;
    return await db.insert('sync_queue', {
      'action': action,
      'data': jsonEncode(data),
      'created_at': DateTime.now().millisecondsSinceEpoch,
    });
  }
  
  Future<List<Map<String, dynamic>>> getSyncQueue() async {
    final db = await database;
    return await db.query(
      'sync_queue',
      orderBy: 'created_at ASC',
    );
  }
  
  Future<int> removeFromSyncQueue(int id) async {
    final db = await database;
    return await db.delete(
      'sync_queue',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
  
  Future<void> close() async {
    final db = await database;
    await db.close();
  }
}

