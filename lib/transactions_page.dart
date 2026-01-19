import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'transaction_model.dart';
import 'edit_transaction_page.dart';

// AI-ASSISTED: หน้าแสดงธุรกรรม + Search + Edit / Delete
class TransactionsPage extends StatefulWidget {
  final List<FinanceTransaction> transactions;
  final Function(String id) onDelete;
  final Function(FinanceTransaction updated) onEdit;

  const TransactionsPage({
    super.key,
    required this.transactions,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  State<TransactionsPage> createState() => _TransactionsPageState();
}

class _TransactionsPageState extends State<TransactionsPage> {
  String searchText = '';

  @override
  Widget build(BuildContext context) {
    final filtered = widget.transactions.where((t) {
      return t.category.contains(searchText) ||
          t.note.contains(searchText);
    }).toList();

    final Map<String, List<FinanceTransaction>> grouped = {};

    for (var t in filtered) {
      final key = DateFormat('d/M/yyyy').format(t.date);
      grouped.putIfAbsent(key, () => []).add(t);
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Transactions'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(56),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
              decoration: InputDecoration(
                hintText: 'Search category / note',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
        ),
      ),
      body: ListView(
        children: grouped.entries.map((entry) {
          final total = entry.value.fold<double>(
            0,
            (sum, t) => t.isIncome ? sum + t.amount : sum - t.amount,
          );

          return Container(
            margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(28),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${entry.key}   $total',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Divider(),
                ...entry.value.map(
                  (t) => _transactionTile(context, t),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _transactionTile(BuildContext context, FinanceTransaction t) {
    return Dismissible(
      key: ValueKey(t.id),

      // 👉 ปัดขวา = Edit
      background: Container(
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.only(left: 20),
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(20),
        ),
        child: const Icon(Icons.edit, color: Colors.white),
      ),

      // 👈 ปัดซ้าย = Delete
      secondaryBackground: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(20),
        ),
        child: const Icon(Icons.delete, color: Colors.white),
      ),

      confirmDismiss: (direction) async {
        if (direction == DismissDirection.startToEnd) {
          final updated = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => EditTransactionPage(transaction: t),
            ),
          );

          if (updated != null && updated is FinanceTransaction) {
            widget.onEdit(updated);
          }
          return false;
        }
        return true;
      },

      onDismissed: (_) => widget.onDelete(t.id),

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(vertical: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Theme.of(context).scaffoldBackgroundColor,
        ),
        child: ListTile(
          title: Text(t.category),
          subtitle: t.note.isNotEmpty ? Text(t.note) : null,
          trailing: Text(
            (t.isIncome ? '+' : '-') + t.amount.toStringAsFixed(0),
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: t.isIncome ? Colors.green : Colors.red,
            ),
          ),
        ),
      ),
    );
  }
}
