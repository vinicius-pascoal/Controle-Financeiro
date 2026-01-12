import '../../domain/entities/transaction.dart';
import '../../domain/repositories/transaction_repository.dart';
import '../datasources/transaction_local_datasource.dart';
import '../models/transaction_model.dart';

class TransactionRepositoryImpl implements TransactionRepository {
  final TransactionLocalDatasource datasource;

  TransactionRepositoryImpl(this.datasource);

  @override
  Future<List<Transaction>> getTransactions() async {
    return await datasource.getTransactions();
  }

  @override
  Future<List<Transaction>> getTransactionsByMonth(int year, int month) async {
    return await datasource.getTransactionsByMonth(year, month);
  }

  @override
  Future<void> addTransaction(Transaction transaction) async {
    final model = TransactionModel.fromEntity(transaction);
    await datasource.insertTransaction(model);
  }

  @override
  Future<void> updateTransaction(Transaction transaction) async {
    final model = TransactionModel.fromEntity(transaction);
    await datasource.updateTransaction(model);
  }

  @override
  Future<void> deleteTransaction(int id) async {
    await datasource.deleteTransaction(id);
  }

  @override
  Future<double> getBalance() async {
    return await datasource.getBalance();
  }

  @override
  Future<Map<String, double>> getExpensesByCategory() async {
    return await datasource.getExpensesByCategory();
  }
}
