class Transaction {
  String title;
  double amount;
  bool isIncome;
  DateTime time;

  Transaction({
    required this.title,
    required this.amount,
    required this.isIncome,
    required this.time,
  });

  Map<String, dynamic> toMap() => {
    "title": title,
    "amount": amount,
    "isIncome": isIncome,
    "time": time.toIso8601String(),
  };

  factory Transaction.fromMap(Map<String, dynamic> map) => Transaction(
    title: map["title"] ?? "",
    amount: (map["amount"] ?? 0).toDouble(),
    isIncome: map["isIncome"] ?? false,
    time: DateTime.parse(map["time"] ?? DateTime.now().toIso8601String()),
  );
}