import '../entities/transaction.dart';
import '../repositories/transaction_repository.dart';

class AddTransaction {
  final TransactionRepository repository;

  AddTransaction(this.repository);

  Future<void> call(Transaction transaction) async {
    if (transaction.amount <= 0) {
      throw Exception('O valor deve ser maior que zero');
    }
    if (transaction.title.isEmpty) {
      throw Exception('O título é obrigatório');
    }
    if (transaction.category.isEmpty) {
      throw Exception('A categoria é obrigatória');
    }

    await repository.addTransaction(transaction);
  }
}
