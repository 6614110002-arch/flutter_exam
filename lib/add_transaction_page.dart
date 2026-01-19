import 'package:flutter/material.dart';
import 'transaction_model.dart';

// AI-ASSISTED: หน้าเพิ่มรายการรายรับ/รายจ่าย
class AddTransactionPage extends StatefulWidget {
  const AddTransactionPage({super.key});

  @override
  State<AddTransactionPage> createState() => _AddTransactionPageState();
}

class _AddTransactionPageState extends State<AddTransactionPage> {
  bool isIncome = false;
  final amountController = TextEditingController();
  final noteController = TextEditingController();

  DateTime selectedDate = DateTime.now();
  String selectedCategory = 'อาหารและเครื่องดื่ม';

  final expenseCategories = [
    'อาหารและเครื่องดื่ม',
    'การเดินทาง',
    'บิล',
    'ช้อปปิ้ง',
    'อื่นๆ',
  ];

  final incomeCategories = [
    'เงินเดือน',
    'อื่นๆ',
  ];

  void _save() {
    if (amountController.text.isEmpty) return;

    // AI-ASSISTED: สร้าง object ธุรกรรม
    final newTransaction = FinanceTransaction(
      id: DateTime.now().toString(),
      isIncome: isIncome,
      amount: double.parse(amountController.text),
      category: selectedCategory,
      note: noteController.text,
      date: selectedDate,
    );

    Navigator.pop(context, newTransaction);
  }

  @override
  Widget build(BuildContext context) {
    final categories =
        isIncome ? incomeCategories : expenseCategories;

    return Scaffold(
      appBar: AppBar(title: const Text('Add Transaction')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            // ปุ่มเลือก รายรับ / รายจ่าย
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

            // กรอกจำนวนเงิน
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration:
                  const InputDecoration(labelText: 'จำนวนเงิน'),
            ),

            const SizedBox(height: 10),

            // เลือกประเภท
            DropdownButtonFormField(
              value: selectedCategory,
              items: categories
                  .map(
                    (e) => DropdownMenuItem(
                      value: e,
                      child: Text(e),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedCategory = value!;
                });
              },
              decoration:
                  const InputDecoration(labelText: 'ประเภท'),
            ),

            const SizedBox(height: 10),

            // บันทึก (ไม่บังคับ)
            TextField(
              controller: noteController,
              decoration:
                  const InputDecoration(labelText: 'บันทึก (ไม่บังคับ)'),
            ),

            const SizedBox(height: 10),

            // เลือกวันที่
            ListTile(
              title: Text(
                'วันที่: ${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
              ),
              trailing: const Icon(Icons.calendar_today),
              onTap: () async {
                final picked = await showDatePicker(
                  context: context,
                  initialDate: selectedDate,
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2030),
                );
                if (picked != null) {
                  setState(() {
                    selectedDate = picked;
                  });
                }
              },
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: _save,
              child: const Text('บันทึก'),
            ),
          ],
        ),
      ),
    );
  }
}
