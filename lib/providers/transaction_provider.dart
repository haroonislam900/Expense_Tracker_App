import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/transaction_model.dart';

class TransactionProvider extends ChangeNotifier {
  final List<TransactionModel> _transactions = [];
  List<TransactionModel> get transactions => _transactions;

  double get totalIncome => _transactions.where((t) => t.isIncome).fold(0, (sum, t) => sum + t.amount);
  double get totalExpense => _transactions.where((t) => !t.isIncome).fold(0, (sum, t) => sum + t.amount);

  late DatabaseReference _dbRef;
  // onValue.listen(...):
  // This keeps watching Firebase in real time.
  // Every time the database changes (a transaction is added, edited, or deleted), this block runs again automatically.



  void startListening(String uid) {
    _dbRef = FirebaseDatabase.instance.ref('users/$uid/transactions');
    _dbRef.onValue.listen((event) {
      final data = event.snapshot.value as Map<dynamic, dynamic>? ?? {};
      _transactions.clear();
      data.forEach((key, value) {
        _transactions.add(TransactionModel.fromMap(value, key));
      });
      notifyListeners();
    });
  }

  Future<void> addTransaction(String title, double amount, bool isIncome) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    final newRef = FirebaseDatabase.instance.ref('users/$uid/transactions').push();
    await newRef.set({
      'title': title,
      'amount': amount,
      'isIncome': isIncome,
    });
  }

  Future<void> deleteTransaction(String id) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;

    await FirebaseDatabase.instance.ref('users/$uid/transactions/$id').remove();
  }
}