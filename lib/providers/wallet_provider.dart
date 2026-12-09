import 'package:flutter/material.dart';
import '../models/transaction.dart';

class WalletProvider extends ChangeNotifier {
  String _userName = "Abebe Bikila";
  String _phoneNumber = "0911234567";
  String _accountNumber = "10009872654";
  double _balance = 4850.75;
  bool _isBalanceVisible = true;
  String _userPin = "123456";

  final List<TransactionModel> _transactions = [
    TransactionModel(
      id: "TB001",
      title: "Money Sent",
      subtitle: "To Chaltu Tolosa (0923456789)",
      amount: 350.00,
      type: TransactionType.sendMoney,
      status: TransactionStatus.completed,
      timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      referenceNumber: "TB-20261125-9921",
      recipientOrSender: "Chaltu Tolosa",
    ),
    TransactionModel(
      id: "TB002",
      title: "Airtime Top-up",
      subtitle: "Own Number (0911234567)",
      amount: 50.00,
      type: TransactionType.buyAirtime,
      status: TransactionStatus.completed,
      timestamp: DateTime.now().subtract(const Duration(days: 1)),
      referenceNumber: "TB-20261124-4412",
      recipientOrSender: "0911234567",
    ),
    TransactionModel(
      id: "TB003",
      title: "Money Received",
      subtitle: "From Dawit Haile (0934567890)",
      amount: 1200.00,
      type: TransactionType.receiveMoney,
      status: TransactionStatus.completed,
      timestamp: DateTime.now().subtract(const Duration(days: 2)),
      referenceNumber: "TB-20261123-8819",
      recipientOrSender: "Dawit Haile",
    ),
    TransactionModel(
      id: "TB004",
      title: "EEU Electricity Bill",
      subtitle: "Meter: 009283746",
      amount: 420.50,
      type: TransactionType.payBill,
      status: TransactionStatus.completed,
      timestamp: DateTime.now().subtract(const Duration(days: 4)),
      referenceNumber: "TB-20261121-1209",
      recipientOrSender: "Ethiopian Electric Utility",
    ),
  ];

  // Getters
  String get userName => _userName;
  String get phoneNumber => _phoneNumber;
  String get accountNumber => _accountNumber;
  double get balance => _balance;
  bool get isBalanceVisible => _isBalanceVisible;
  List<TransactionModel> get transactions => List.unmodifiable(_transactions);

  void toggleBalanceVisibility() {
    _isBalanceVisible = !_isBalanceVisible;
    notifyListeners();
  }

  bool verifyPin(String enteredPin) {
    return enteredPin == _userPin;
  }

  bool sendMoney({
    required String recipientPhone,
    required String recipientName,
    required double amount,
    required String reason,
  }) {
    if (amount <= 0 || amount > _balance) {
      return false;
    }

    _balance -= amount;
    final newTx = TransactionModel(
      id: "TB${DateTime.now().millisecondsSinceEpoch}",
      title: "Money Sent",
      subtitle: "To $recipientName ($recipientPhone)",
      amount: amount,
      type: TransactionType.sendMoney,
      status: TransactionStatus.completed,
      timestamp: DateTime.now(),
      referenceNumber: "TB-${DateTime.now().millisecondsSinceEpoch.toString().substring(5)}",
      recipientOrSender: recipientName,
    );

    _transactions.insert(0, newTx);
    notifyListeners();
    return true;
  }

  bool buyAirtime({
    required String targetPhone,
    required double amount,
    required String packageTitle,
  }) {
    if (amount <= 0 || amount > _balance) {
      return false;
    }

    _balance -= amount;
    final newTx = TransactionModel(
      id: "TB${DateTime.now().millisecondsSinceEpoch}",
      title: packageTitle.isEmpty ? "Airtime Top-up" : packageTitle,
      subtitle: targetPhone == _phoneNumber ? "Own Number ($targetPhone)" : "Recipient ($targetPhone)",
      amount: amount,
      type: TransactionType.buyAirtime,
      status: TransactionStatus.completed,
      timestamp: DateTime.now(),
      referenceNumber: "TB-${DateTime.now().millisecondsSinceEpoch.toString().substring(5)}",
      recipientOrSender: targetPhone,
    );

    _transactions.insert(0, newTx);
    notifyListeners();
    return true;
  }
}
