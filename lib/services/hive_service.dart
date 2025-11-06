import 'package:hive/hive.dart';
import '../models/transaction.dart';

class HiveService {
  static String transactionTable = "transactionTable";

  static Future<void> init() async {
    await Hive.openBox(transactionTable);
  }

  static Box get _transactionBox => Hive.box(transactionTable);

  static Future<void> saveTransaction(Transaction transaction) async {
    await _transactionBox.add(transaction.toMap());
  }

  static Future<void> updateTransaction(int index, Transaction transaction) async {
    await _transactionBox.putAt(index, transaction.toMap());
  }

  static Future<void> deleteTransaction(int index) async {
    await _transactionBox.deleteAt(index);
  }

  static List<Transaction> getAllTransactions() {
    final tList = _transactionBox.values.toList();
    return tList.map((element) => Transaction.fromMap(Map<String, dynamic>.from(element))).toList();
  }

  static double getTotalIncome() {
    return getAllTransactions()
        .where((trx) => trx.isIncome)
        .fold(0.0, (sum, trx) => sum + trx.amount);
  }

  static double getTotalExpense() {
    return getAllTransactions()
        .where((trx) => !trx.isIncome)
        .fold(0.0, (sum, trx) => sum + trx.amount);
  }

  static double getTotalBalance() => getTotalIncome() - getTotalExpense();
}