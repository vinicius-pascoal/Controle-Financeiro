import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/database/database_helper.dart';
import '../../data/datasources/transaction_local_datasource.dart';
import '../../data/repositories/transaction_repository_impl.dart';
import '../../domain/entities/transaction.dart';
import '../../domain/repositories/transaction_repository.dart';
import '../../domain/usecases/add_transaction.dart';
import '../../domain/usecases/delete_transaction.dart';
import '../../domain/usecases/get_transactions.dart';

// Providers de dependências
final databaseHelperProvider = Provider<DatabaseHelper>((ref) {
  return DatabaseHelper();
});

final transactionDatasourceProvider =
    Provider<TransactionLocalDatasource>((ref) {
  final dbHelper = ref.watch(databaseHelperProvider);
  return TransactionLocalDatasource(dbHelper);
});

final transactionRepositoryProvider = Provider<TransactionRepository>((ref) {
  final datasource = ref.watch(transactionDatasourceProvider);
  return TransactionRepositoryImpl(datasource);
});

// Providers de Use Cases
final addTransactionProvider = Provider<AddTransaction>((ref) {
  final repository = ref.watch(transactionRepositoryProvider);
  return AddTransaction(repository);
});

final getTransactionsProvider = Provider<GetTransactions>((ref) {
  final repository = ref.watch(transactionRepositoryProvider);
  return GetTransactions(repository);
});

final deleteTransactionProvider = Provider<DeleteTransaction>((ref) {
  final repository = ref.watch(transactionRepositoryProvider);
  return DeleteTransaction(repository);
});

// Estado da aplicação
class TransactionState {
  final List<Transaction> transactions;
  final double balance;
  final Map<String, double> expensesByCategory;
  final bool isLoading;
  final String? error;

  TransactionState({
    this.transactions = const [],
    this.balance = 0.0,
    this.expensesByCategory = const {},
    this.isLoading = false,
    this.error,
  });

  TransactionState copyWith({
    List<Transaction>? transactions,
    double? balance,
    Map<String, double>? expensesByCategory,
    bool? isLoading,
    String? error,
  }) {
    return TransactionState(
      transactions: transactions ?? this.transactions,
      balance: balance ?? this.balance,
      expensesByCategory: expensesByCategory ?? this.expensesByCategory,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

// Controller
class TransactionController extends StateNotifier<TransactionState> {
  final GetTransactions getTransactions;
  final AddTransaction addTransaction;
  final DeleteTransaction deleteTransaction;
  final TransactionRepository repository;

  TransactionController({
    required this.getTransactions,
    required this.addTransaction,
    required this.deleteTransaction,
    required this.repository,
  }) : super(TransactionState()) {
    loadTransactions();
  }

  Future<void> loadTransactions() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final transactions = await getTransactions();
      final balance = await repository.getBalance();
      final expensesByCategory = await repository.getExpensesByCategory();

      state = state.copyWith(
        transactions: transactions,
        balance: balance,
        expensesByCategory: expensesByCategory,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> addNewTransaction(Transaction transaction) async {
    try {
      await addTransaction(transaction);
      await loadTransactions();
    } catch (e) {
      state = state.copyWith(error: e.toString());
      rethrow;
    }
  }

  Future<void> removeTransaction(int id) async {
    try {
      await deleteTransaction(id);
      await loadTransactions();
    } catch (e) {
      state = state.copyWith(error: e.toString());
    }
  }

  Future<void> loadTransactionsByMonth(int year, int month) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final transactions = await getTransactions.byMonth(year, month);
      state = state.copyWith(
        transactions: transactions,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }
}

// Provider do Controller
final transactionControllerProvider =
    StateNotifierProvider<TransactionController, TransactionState>((ref) {
  final getTransactionsUseCase = ref.watch(getTransactionsProvider);
  final addTransactionUseCase = ref.watch(addTransactionProvider);
  final deleteTransactionUseCase = ref.watch(deleteTransactionProvider);
  final repository = ref.watch(transactionRepositoryProvider);

  return TransactionController(
    getTransactions: getTransactionsUseCase,
    addTransaction: addTransactionUseCase,
    deleteTransaction: deleteTransactionUseCase,
    repository: repository,
  );
});
