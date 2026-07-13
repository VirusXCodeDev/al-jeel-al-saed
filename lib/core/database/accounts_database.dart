import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class SavedAccount {
  final int? id;
  final String email;
  final String? name;
  final String? avatarUrl;
  final String? role;
  final int lastUsedAt;

  const SavedAccount({
    this.id,
    required this.email,
    this.name,
    this.avatarUrl,
    this.role,
    required this.lastUsedAt,
  });

  SavedAccount copyWith({int? lastUsedAt}) => SavedAccount(
        id: id,
        email: email,
        name: name,
        avatarUrl: avatarUrl,
        role: role,
        lastUsedAt: lastUsedAt ?? this.lastUsedAt,
      );

  Map<String, dynamic> toMap() => {
        if (id != null) 'id': id,
        'email': email,
        'name': name,
        'avatar_url': avatarUrl,
        'role': role,
        'last_used_at': lastUsedAt,
      };

  factory SavedAccount.fromMap(Map<String, dynamic> map) => SavedAccount(
        id: map['id'] as int?,
        email: map['email'] as String,
        name: map['name'] as String?,
        avatarUrl: map['avatar_url'] as String?,
        role: map['role'] as String?,
        lastUsedAt: map['last_used_at'] as int,
      );
}

class AccountsDatabase {
  static const _dbName = 'biometric_accounts.db';
  static const _table = 'saved_accounts';
  static Database? _db;

  static Future<Database> get _database async {
    return _db ??= await _open();
  }

  static Future<Database> _open() async {
    final path = join(await getDatabasesPath(), _dbName);
    return openDatabase(
      path,
      version: 2,
      onCreate: (db, _) => db.execute('''
        CREATE TABLE $_table (
          id           INTEGER PRIMARY KEY AUTOINCREMENT,
          email        TEXT    NOT NULL UNIQUE,
          name         TEXT,
          avatar_url   TEXT,
          role         TEXT,
          last_used_at INTEGER NOT NULL
        )
      '''),
      onUpgrade: (db, oldVersion, newVersion) async {
        // Drop and recreate — credentials are in SecureStorage, no real data lost
        await db.execute('DROP TABLE IF EXISTS $_table');
        await db.execute('''
          CREATE TABLE $_table (
            id           INTEGER PRIMARY KEY AUTOINCREMENT,
            email        TEXT    NOT NULL UNIQUE,
            name         TEXT,
            avatar_url   TEXT,
            role         TEXT,
            last_used_at INTEGER NOT NULL
          )
        ''');
      },
    );
  }

  static Future<void> saveAccount(SavedAccount account) async {
    final db = await _database;
    await db.insert(
      _table,
      account.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  static Future<List<SavedAccount>> getAccounts() async {
    final db = await _database;
    final rows = await db.query(_table, orderBy: 'last_used_at DESC');
    return rows.map(SavedAccount.fromMap).toList();
  }

  static Future<void> removeAccount(String email) async {
    final db = await _database;
    await db.delete(_table, where: 'email = ?', whereArgs: [email]);
  }

  static Future<void> clearAll() async {
    final db = await _database;
    await db.delete(_table);
  }
}
