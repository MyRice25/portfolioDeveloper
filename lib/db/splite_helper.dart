import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:portfolio_dev/models/contact/contact_model.dart';
import 'package:sqflite/sqflite.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

class ContactDb {
  final String name;
  final String email;
  final String phone;
  final String message;

  ContactDb({
    required this.name,
    required this.email,
    required this.phone,
    required this.message,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'message': message,
    };
  }

  static ContactDb fromMap(Map<String, dynamic> map) {
    return ContactDb(
      name: map['name'],
      email: map['email'],
      phone: map['phone'],
      message: map['message'],
    );
  }
}

class ContactDbHybrid {
  ContactDbHybrid._internal();
  static final ContactDbHybrid instance = ContactDbHybrid._internal();

  static const _boxName = 'contacts_box';
  Database? _db;
  Box? _hiveBox;

  Future<void> init() async {
    if (kIsWeb) {
      await Hive.initFlutter();
      _hiveBox = await Hive.openBox(_boxName);
    } else {
      final dir = await getApplicationDocumentsDirectory();
      final path = p.join(dir.path, 'contacts.db');
      _db = await openDatabase(
        path,
        version: 1,
        onCreate: (db, version) async {
          await db.execute('''
            CREATE TABLE contacts(
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              name TEXT,
              email TEXT,
              phone TEXT,
              message TEXT,
              createdAt TEXT
            )
          ''');
        },
      );
    }
  }

  Future<void> insert(ContactModel contact) async {
    if (kIsWeb) {
      await _hiveBox?.add(contact.toMap());
    } else {
      await _db?.insert('contacts', contact.toMap());
    }
  }

  Future<List<ContactModel>> getAll() async {
    if (kIsWeb) {
      final data = _hiveBox?.values ?? [];
      return data
          .map((e) => ContactModel.fromMap(Map<String, dynamic>.from(e)))
          .toList();
    } else {
      final data = await _db?.query('contacts') ?? [];
      return data.map((e) => ContactModel.fromMap(e)).toList();
    }
  }
}
