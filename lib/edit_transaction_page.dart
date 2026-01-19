import 'package:flutter/material.dart';
import 'transaction_model.dart';

// AI-ASSISTED: หน้าแก้ไขธุรกรรม
class EditTransactionPage extends StatefulWidget {
  final FinanceTransaction transaction;

  const EditTransactionPage({super.key, required this.transaction});

  @override
  State<EditTransactionPage> createState() => _EditTransactionPageState();
}

class _EditTransactionPageState extends State<EditTransactionPage> {
  late bool isIncome;
  late TextEditingController amountController;
  late TextEditingController noteController;
  late DateTime selectedDate;
  late String selectedCategory;

  final expenseCategories = [
    'อาหารและเครื่องดื่ม',
    'การเดินทาง',
    'บิล',
    'ช้อปปิ้ง',
    'อื่นๆ',
  ];

  final incomeCategories = ['เงินเดือน', 'อื่นๆ'];

  @override
  void initState() {
    super.initState();
    isIncome = widget.transaction.isIncome;
    amountController =
        TextEditingController(text: widget.transaction.amount.toString());
    noteController =
        TextEditingController(text: widget.transaction.note);
    selectedDate = widget.transaction.date;
    selectedCategory = widget.transaction.category;
  }

  void _save() {
    final updated = FinanceTransaction(
      id: widget.transaction.id,
      isIncome: isIncome,
      amount: double.parse(amountController.text),
      category: selectedCategory,
      note: noteController.text,
      date: selectedDate,
    );

    Navigator.pop(context, updated);
  }

  @override
  Widget build(BuildContext context) {
    final categories =
        isIncome ? incomeCategories : expenseCategories;

    return Scaffold(
      appBar: AppBar(title: const Text('Edit Transaction')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          !isIncome ? Colors.red : Colors.grey,
                    ),
                    onPressed: () {
                      setState(() {
                        isIncome = false;
                        selectedCategory = expenseCategories.first;
                      });
                    },
                    child: const Text('รายจ่าย'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          isIncome ? Colors.green : Colors.grey,
                    ),
                    onPressed: () {
                      setState(() {
                        isIncome = true;
                        selectedCategory = incomeCategories.first;
                      });
                    },
                    child: const Text('รายรับ'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration:
                  const InputDecoration(labelText: 'จำนวนเงิน'),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField(
              value: selectedCategory,
              items: categories
                  .map((e) =>
                      DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (value) =>
                  setState(() => selectedCategory = value!),
              decoration:
                  const InputDecoration(labelText: 'ประเภท'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: noteController,
              decoration:
                  const InputDecoration(labelText: 'บันทึก'),
            ),
            const SizedBox(height: 10),
            ListTile(
              title: Text(
                  'วันที่: ${selectedDate.day}/${selectedDate.month}/${selectedDate.year}'),
              trailing: const Icon(Icons.calendar_today),
              onTap: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: selectedDate,
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2030),
                );
                if (picked != null) {
                  setState(() => selectedDate = picked);
                }
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _save,
              child: const Text('บันทึกการแก้ไข'),
            ),
          ],
        ),
      ),
    );
  }
}
