import 'dart:io';
import 'package:sqlite3/sqlite3.dart';

void main() {
  final db = sqlite3.open('library.db');

  db.execute('''
    CREATE TABLE IF NOT EXISTS books (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      title TEXT,
      author TEXT,
      quantity INTEGER
    );
  ''');

  print('Welcome to Library Management System');

  while (true) {
    print('\n--- Library Menu ---');
    print('1. Add Book');
    print('2. View Books');
    print('3. Total Books');
    print('4. Exit');
    stdout.write('Choose option: ');

    final choice = stdin.readLineSync();

    if (choice == '1') {
      addBook(db);
    } else if (choice == '2') {
      viewBooks(db);
    } else if (choice == '3') {
      totalBooks(db);
    } else if (choice == '4') {
      db.dispose();
      print('Thank you!');
      break;
    } else {
      print('Invalid option');
    }
  }
}

void addBook(Database db) {
  stdout.write('Book title: ');
  final title = stdin.readLineSync();

  stdout.write('Author name: ');
  final author = stdin.readLineSync();

  stdout.write('Quantity: ');
  final qty = int.parse(stdin.readLineSync()!);

  db.execute('INSERT INTO books (title, author, quantity) VALUES (?, ?, ?)', [
    title,
    author,
    qty,
  ]);

  print('Book added successfully');
}

void viewBooks(Database db) {
  final result = db.select('SELECT * FROM books');

  if (result.isEmpty) {
    print('No books found');
    return;
  }

  for (final row in result) {
    print('\nID: ${row['id']}');
    print('Title : ${row['title']}');
    print('Author : ${row['author']}');
    print('Quantity : ${row['quantity']}');
    print('--------------------');
  }
}

void totalBooks(Database db) {
  final result = db.select('SELECT SUM(quantity) AS total FROM books');

  final total = result.first['total'] ?? 0;
  print('Total Books Available: $total');
}
