import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../providers/auth_provider.dart';
import '../providers/transaction_provider.dart';
import 'add_transaction_screen.dart';
import '../widgets/transaction_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    final uid = FirebaseAuth
        .instance
        .currentUser
        ?.uid; //?. means “if currentUser is not null,
    // get its UID; otherwise return null.”
    if (uid != null) {
      Provider.of<TransactionProvider>(
        context,
        listen: false,
      ).startListening(uid);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TransactionProvider>(context);
    final AuthProvider = Provider.of<authProvider>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.brown.shade700,
        title: const Text(
          'Expense Tracker',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
            color: Colors.white,
            letterSpacing: 1.2,
          ),
        ),
        centerTitle: true,
        elevation: 6,
        shadowColor: Colors.brown.shade200,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: IconButton(
              color: Colors.white,
              icon: const Icon(Icons.logout),
              onPressed: () async {
                await AuthProvider.logout();
                Navigator.pushReplacementNamed(context, '/');
              },
              tooltip: "Logout",
            ),
          ),
        ],
      ),

      body: Column(
        children: [
          Card(
            margin: const EdgeInsets.all(16),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const Text(
                    "Monthly Summary",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Column(
                        children: [
                          const Text(
                            "Income",
                            style: TextStyle(color: Colors.green),
                          ),
                          Text("Rs ${provider.totalIncome.toStringAsFixed(2)}"),
                        ],
                      ),
                      Column(
                        children: [
                          const Text(
                            "Expense",
                            style: TextStyle(color: Colors.red),
                          ),
                          Text(
                            "Rs ${provider.totalExpense.toStringAsFixed(2)}",
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          const Text(
                            "Balance",
                            style: TextStyle(color: Colors.blue),
                          ),
                          Text(
                            "Rs ${(provider.totalIncome - provider.totalExpense).toStringAsFixed(2)}",
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          const Expanded(child: TransactionTileList()),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (_) => AddTransactionScreen(),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
