import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../models/transaction_model.dart';

class TransactionProvider extends ChangeNotifier {
  late Box<TransactionModel> _box;
  List<TransactionModel> _transactions = [];

  List<TransactionModel> get transactions => _transactions;

  double get totalExpenses {
    return _transactions.fold(0.0, (sum, item) => sum + item.amount);
  }

  TransactionProvider() {
    _init();
  }

  void _init() {
    _box = Hive.box<TransactionModel>('transactions');
    _loadTransactions();
  }

  void _loadTransactions() {
    _transactions = _box.values.toList();
    _transactions.sort((a, b) => b.date.compareTo(a.date));
    notifyListeners();
  }

  Future<void> addTransaction({
    required double amount,
    required String category,
    required String note,
    required DateTime date,
  }) async {
    final transaction = TransactionModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      amount: amount,
      category: category,
      note: note,
      date: date,
    );

    await _box.put(transaction.id, transaction);
    _loadTransactions();
  }

  Future<void> deleteTransaction(String id) async {
    await _box.delete(id);
    _loadTransactions();
  }

  List<TransactionModel> getTransactionsByMonth(int year, int month) {
    return _transactions.where((t) {
      return t.date.year == year && t.date.month == month;
    }).toList();
  }
}
