enum TransactionType {
  sendMoney,
  receiveMoney,
  buyAirtime,
  payBill,
  cashOut,
  cashIn,
}

enum TransactionStatus {
  completed,
  pending,
  failed,
}

class TransactionModel {
  final String id;
  final String title;
  final String subtitle;
  final double amount;
  final TransactionType type;
  final TransactionStatus status;
  final DateTime timestamp;
  final String referenceNumber;
  final String recipientOrSender;

  TransactionModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.type,
    required this.status,
    required this.timestamp,
    required this.referenceNumber,
    required this.recipientOrSender,
  });

  bool get isCredit => type == TransactionType.receiveMoney || type == TransactionType.cashIn;
}
