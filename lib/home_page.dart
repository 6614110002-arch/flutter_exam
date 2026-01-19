import 'package:flutter/material.dart';
import 'overview_page.dart';
import 'transactions_page.dart';
import 'profile_page.dart';
import 'add_transaction_page.dart';
import 'transaction_model.dart';

// AI-ASSISTED: HomePage เป็น state กลางของแอป
class HomePage extends StatefulWidget {
  final String email;
  const HomePage({super.key, required this.email});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;
  final List<FinanceTransaction> _transactions = [];

  void _deleteTransaction(String id) {
    setState(() {
      _transactions.removeWhere((t) => t.id == id);
    });
  }

  void _editTransaction(FinanceTransaction updated) {
    setState(() {
      final index =
          _transactions.indexWhere((t) => t.id == updated.id);
      if (index != -1) {
        _transactions[index] = updated;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      OverviewPage(transactions: _transactions),
      TransactionsPage(
        transactions: _transactions,
        onDelete: _deleteTransaction,
        onEdit: _editTransaction,
      ),
      const SizedBox(),
      ProfilePage(email: widget.email),
    ];

    return Scaffold(
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (index) async {
          // ADD
          if (index == 2) {
            final result = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const AddTransactionPage(),
              ),
            );

            if (result != null && result is FinanceTransaction) {
              setState(() {
                _transactions.add(result);
              });
            }
            return;
          }

          setState(() => _currentIndex = index);
        },
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.dashboard), label: 'Overview'),
          BottomNavigationBarItem(
              icon: Icon(Icons.list), label: 'Transactions'),
          BottomNavigationBarItem(
              icon: Icon(Icons.add_circle, size: 36), label: 'Add'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
