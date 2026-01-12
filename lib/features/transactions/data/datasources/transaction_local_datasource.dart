import 'package:sqflite/sqflite.dart';
import '../../../../core/database/database_helper.dart';
import '../models/transaction_model.dart';

class TransactionLocalDatasource {
  final DatabaseHelper databaseHelper;

  TransactionLocalDatasource(this.databaseHelper);

  Future<List<TransactionModel>> getTransactions() async {
    final db = await databaseHelper.database;
    final result = await db.query(
      'transactions',
      orderBy: 'date DESC',
    );

    return result.map((map) => TransactionModel.fromMap(map)).toList();
  }

  Future<List<TransactionModel>> getTransactionsByMonth(
    int year,
    int month,
  ) async {
    final db = await databaseHelper.database;
    final startDate = DateTime(year, month, 1);
    final endDate = DateTime(year, month + 1, 0, 23, 59, 59);

    final result = await db.query(
      'transactions',
      where: 'date >= ? AND date <= ?',
      whereArgs: [
        startDate.toIso8601String(),
        endDate.toIso8601String(),
      ],
      orderBy: 'date DESC',
    );

    return result.map((map) => TransactionModel.fromMap(map)).toList();
  }

  Future<int> insertTransaction(TransactionModel transaction) async {
    final db = await databaseHelper.database;
    return await db.insert(
      'transactions',
      transaction.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> updateTransaction(TransactionModel transaction) async {
    final db = await databaseHelper.database;
    await db.update(
      'transactions',
      transaction.toMap(),
      where: 'id = ?',
      whereArgs: [transaction.id],
    );
  }

  Future<void> deleteTransaction(int id) async {
    final db = await databaseHelper.database;
    await db.delete(
      'transactions',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<double> getBalance() async {
    final db = await databaseHelper.database;

    final incomeResult = await db.rawQuery(
      'SELECT SUM(amount) as total FROM transactions WHERE type = ?',
      ['income'],
    );

    final expenseResult = await db.rawQuery(
      'SELECT SUM(amount) as total FROM transactions WHERE type = ?',
      ['expense'],
    );

    final income = incomeResult.first['total'] as double? ?? 0.0;
    final expense = expenseResult.first['total'] as double? ?? 0.0;

    return income - expense;
  }

  Future<Map<String, double>> getExpensesByCategory() async {
    final db = await databaseHelper.database;

    final result = await db.rawQuery(
      'SELECT category, SUM(amount) as total FROM transactions WHERE type = ? GROUP BY category',
      ['expense'],
    );

    return {
      for (var row in result) row['category'] as String: row['total'] as double
    };
  }
}
