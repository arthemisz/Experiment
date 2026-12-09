import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/transaction.dart';
import '../providers/wallet_provider.dart';
import '../theme/colors.dart';

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  int _selectedFilterIndex = 0;
  final List<String> _filters = ["All", "Sent", "Received", "Airtime", "Bills"];

  @override
  Widget build(BuildContext context) {
    final wallet = Provider.of<WalletProvider>(context);
    final currencyFormatter = NumberFormat("#,##0.00", "en_US");

    final filteredList = wallet.transactions.where((tx) {
      if (_selectedFilterIndex == 0) return true;
      if (_selectedFilterIndex == 1) return tx.type == TransactionType.sendMoney;
      if (_selectedFilterIndex == 2) return tx.type == TransactionType.receiveMoney;
      if (_selectedFilterIndex == 3) return tx.type == TransactionType.buyAirtime;
      if (_selectedFilterIndex == 4) return tx.type == TransactionType.payBill;
      return true;
    }).toList();

    return Scaffold(
      backgroundColor: TelebirrColors.background,
      appBar: AppBar(
        title: const Text("Transaction History", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: TelebirrColors.textDark,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Filter Chips
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(_filters.length, (index) {
                  final isSelected = _selectedFilterIndex == index;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(_filters[index]),
                      selected: isSelected,
                      selectedColor: TelebirrColors.primaryBlue,
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.white : TelebirrColors.textDark,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                      onSelected: (selected) {
                        if (selected) setState(() => _selectedFilterIndex = index);
                      },
                    ),
                  );
                }),
              ),
            ),
          ),
          const SizedBox(height: 12),
          // Transaction List
          Expanded(
            child: filteredList.isEmpty
                ? const Center(
                    child: Text("No transactions in this category", style: TextStyle(color: TelebirrColors.textMuted)),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: filteredList.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final tx = filteredList[index];
                      final isCredit = tx.isCredit;

                      return Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.02),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          leading: CircleAvatar(
                            radius: 22,
                            backgroundColor: isCredit
                                ? TelebirrColors.success.withOpacity(0.12)
                                : TelebirrColors.primaryBlue.withOpacity(0.12),
                            child: Icon(
                              isCredit ? Icons.arrow_downward_rounded : Icons.arrow_upward_rounded,
                              color: isCredit ? TelebirrColors.success : TelebirrColors.primaryBlue,
                            ),
                          ),
                          title: Text(tx.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 4),
                              Text(tx.subtitle, style: const TextStyle(fontSize: 12, color: TelebirrColors.textMuted)),
                              const SizedBox(height: 2),
                              Text(
                                "Ref: ${tx.referenceNumber}",
                                style: const TextStyle(fontSize: 10, color: TelebirrColors.textLight),
                              ),
                            ],
                          ),
                          trailing: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                "${isCredit ? '+' : '-'}${currencyFormatter.format(tx.amount)} ETB",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: isCredit ? TelebirrColors.success : TelebirrColors.danger,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                DateFormat("MMM d, HH:mm").format(tx.timestamp),
                                style: const TextStyle(fontSize: 11, color: TelebirrColors.textMuted),
                              ),
                            ],
                          ),
                          onTap: () => _showReceiptModal(context, tx, currencyFormatter),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  void _showReceiptModal(BuildContext context, TransactionModel tx, NumberFormat formatter) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(10)),
            ),
            const SizedBox(height: 20),
            const Icon(Icons.check_circle_rounded, color: TelebirrColors.success, size: 50),
            const SizedBox(height: 12),
            const Text("Transaction Details", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(
              "${tx.isCredit ? '+' : '-'}${formatter.format(tx.amount)} ETB",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w900,
                color: tx.isCredit ? TelebirrColors.success : TelebirrColors.primaryBlue,
              ),
            ),
            const Divider(height: 32),
            _buildReceiptRow("Type", tx.title),
            _buildReceiptRow("Target", tx.recipientOrSender),
            _buildReceiptRow("Reference ID", tx.referenceNumber),
            _buildReceiptRow("Date & Time", DateFormat("yyyy-MM-dd HH:mm:ss").format(tx.timestamp)),
            _buildReceiptRow("Service Fee", "0.00 ETB"),
            _buildReceiptRow("Status", "COMPLETED"),
            const SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: TelebirrColors.primaryBlue,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () => Navigator.pop(ctx),
              child: const Text("Close"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReceiptRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: TelebirrColors.textMuted, fontSize: 13)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: TelebirrColors.textDark)),
        ],
      ),
    );
  }
}
