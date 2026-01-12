import '../entities/transaction.dart';
import '../repositories/transaction_repository.dart';

class GetTransactions {
  final TransactionRepository repository;

  GetTransactions(this.repository);

  Future<List<Transaction>> call() async {
    return await repository.getTransactions();
  }

  Future<List<Transaction>> byMonth(int year, int month) async {
    return await repository.getTransactionsByMonth(year, month);
  }
}
