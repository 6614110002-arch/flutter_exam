import 'package:flutter/material.dart';
import 'transaction_model.dart';

// AI-ASSISTED: หน้า Overview แสดงภาพรวม + ReorderableListView
class OverviewPage extends StatefulWidget {
  final List<FinanceTransaction> transactions;

  const OverviewPage({super.key, required this.transactions});

  @override
  State<OverviewPage> createState() => _OverviewPageState();
}

class _OverviewPageState extends State<OverviewPage> {
  // AI-ASSISTED: bubble summary ที่ reorder ได้
  late List<_SummaryItem> _summaryItems;

  @override
  void initState() {
    super.initState();
    _summaryItems = [
      _SummaryItem(id: 'income', title: 'Income', color: Colors.green),
      _SummaryItem(id: 'expense', title: 'Expense', color: Colors.red),
      _SummaryItem(id: 'balance', title: 'Balance', color: Colors.blue),
    ];
  }

  double get income => widget.transactions
      .where((t) => t.isIncome)
      .fold(0, (sum, t) => sum + t.amount);

  double get expense => widget.transactions
      .where((t) => !t.isIncome)
      .fold(0, (sum, t) => sum + t.amount);

  double _getAmount(String id) {
    switch (id) {
      case 'income':
        return income;
      case 'expense':
        return expense;
      case 'balance':
        return income - expense;
      default:
        return 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Overview')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ReorderableListView(
          onReorder: (oldIndex, newIndex) {
            // AI-ASSISTED: reorder bubble summary
            setState(() {
              if (newIndex > oldIndex) newIndex--;
              final item = _summaryItems.removeAt(oldIndex);
              _summaryItems.insert(newIndex, item);
            });
          },
          children: _summaryItems.map((item) {
            return _bubble(
              key: ValueKey(item.id), // AI-ASSISTED: ใช้ ValueKey
              title: item.title,
              amount: _getAmount(item.id),
              color: item.color,
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _bubble({
    required Key key,
    required String title,
    required double amount,
    required Color color,
  }) {
    return Container(
      key: key,
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(32),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 8),
          Text(
            amount.toStringAsFixed(0),
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

// AI-ASSISTED: model สำหรับ bubble summary
class _SummaryItem {
  final String id;
  final String title;
  final Color color;

  _SummaryItem({
    required this.id,
    required this.title,
    required this.color,
  });
}
