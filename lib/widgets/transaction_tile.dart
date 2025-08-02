import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/transaction_model.dart';
import '../providers/transaction_provider.dart';

class TransactionTileList extends StatelessWidget {
  const TransactionTileList({super.key});

  @override
  Widget build(BuildContext context) {
    final transactions = Provider.of<TransactionProvider>(context).transactions;

    if (transactions.isEmpty) {
      return const Center(child: Text("No transactions found."));
    }

    return ListView.builder(
      itemCount: transactions.length,
      itemBuilder: (context, index) {
        final tx = transactions[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: ListTile(
            title: Text(tx.title),
            subtitle: Text("Rs ${tx.amount.toStringAsFixed(2)}"),
            trailing: IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () {
                Provider.of<TransactionProvider>(context, listen: false).deleteTransaction(tx.id);
              },
            ),
            leading: CircleAvatar(
              backgroundColor: tx.isIncome ? Colors.green : Colors.red,
              child: Icon(tx.isIncome ? Icons.arrow_downward : Icons.arrow_upward, color: Colors.white),
            ),
          ),
        );
      },
    );
  }
}