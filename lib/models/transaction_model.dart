class TransactionModel {
  final String id;
  final String title;
  final double amount;
  final bool isIncome;

  TransactionModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.isIncome,
  });

  factory TransactionModel.fromMap(Map<dynamic, dynamic> map, String id) {
    return TransactionModel(
      id: id,
      title: map['title'],
      amount: (map['amount'] as num).toDouble(),
      isIncome: map['isIncome'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'amount': amount,
      'isIncome': isIncome,
    };
  }
}