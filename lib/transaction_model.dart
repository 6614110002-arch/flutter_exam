// AI-ASSISTED: model สำหรับเก็บข้อมูลธุรกรรม
class FinanceTransaction {
  final String id;
  final bool isIncome; // true = รายรับ, false = รายจ่าย
  final double amount;
  final String category;
  final String note;
  final DateTime date;

  FinanceTransaction({
    required this.id,
    required this.isIncome,
    required this.amount,
    required this.category,
    required this.note,
    required this.date,
  }); 
}
