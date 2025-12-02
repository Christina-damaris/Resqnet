import 'dart:async';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import '../models/message_model.dart'; // Correct import path for MessageModel

class DatabaseHelper {
  static Database? _database;

  // Singleton pattern for Database
  static Future<Database> get database async {
    if (_database != null) {
      return _database!;
    } else {
      _database = await _initDatabase();
      return _database!;
    }
  }

  // Initialize the database
  static Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    return await openDatabase(
      join(dbPath, 'resqnet.db'),
      onCreate: (db, version) async {
        await db.execute(''' 
          CREATE TABLE messages(
            id TEXT PRIMARY KEY,
            senderId TEXT,
            receiverId TEXT,
            content TEXT,
            timestamp TEXT,
            isSent INTEGER
          )
        ''');

        // If you want to insert a sample message on first app launch
        // db.insert('messages', sampleMessage.toMap());
      },
      version: 1,
    );
  }

  // Insert a message into the database
  static Future<void> insertMessage(MessageModel message) async {
    final db = await database;
    await db.insert(
      'messages',
      message.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace, // Avoid duplicates
    );
  }

  // Get all messages
  static Future<List<MessageModel>> getAllMessages() async {
    final db = await database;
    final result = await db.query('messages');
    return result.map((map) => MessageModel.fromMap(map)).toList();
  }

  // Check if a message is already stored (to prevent duplicates)
  static Future<bool> isMessageStored(String messageId) async {
    final db = await database;
    final result = await db.query(
      'messages',
      where: 'id = ?',
      whereArgs: [messageId],
    );
    return result.isNotEmpty;
  }
}
