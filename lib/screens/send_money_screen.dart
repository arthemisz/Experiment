import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../providers/wallet_provider.dart';
import '../theme/colors.dart';
import '../widgets/pin_bottom_sheet.dart';

class SendMoneyScreen extends StatefulWidget {
  const SendMoneyScreen({super.key});

  @override
  State<SendMoneyScreen> createState() => _SendMoneyScreenState();
}

class _SendMoneyScreenState extends State<SendMoneyScreen> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  final TextEditingController _reasonController = TextEditingController();

  final List<double> _quickAmounts = [50, 100, 200, 500, 1000];
  String? _error;

  void _triggerTransfer() {
    final phone = _phoneController.text.trim();
    final amountText = _amountController.text.trim();
    final amount = double.tryParse(amountText);

    if (phone.isEmpty || phone.length < 9) {
      setState(() => _error = "Please enter a valid phone number (e.g. 0912345678)");
      return;
    }
    if (amount == null || amount <= 0) {
      setState(() => _error = "Please enter a valid amount");
      return;
    }

    final wallet = Provider.of<WalletProvider>(context, listen: false);
    if (amount > wallet.balance) {
      setState(() => _error = "Insufficient balance. Available: ${wallet.balance} ETB");
      return;
    }

    setState(() => _error = null);

    // Open PIN confirmation bottom sheet
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => PinBottomSheet(
        title: "Confirm Send Money",
        amount: "${NumberFormat('#,##0.00').format(amount)} ETB",
        onSuccess: () {
          final success = wallet.sendMoney(
            recipientPhone: phone,
            recipientName: "Recipient ($phone)",
            amount: amount,
            reason: _reasonController.text.isEmpty ? "Personal Transfer" : _reasonController.text,
          );

          if (success) {
            _showSuccessDialog(phone, amount);
          }
        },
      ),
    );
  }

  void _showSuccessDialog(String phone, double amount) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Color(0xFFE8F5E9),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.check_circle_rounded, color: TelebirrColors.success, size: 54),
            ),
            const SizedBox(height: 16),
            const Text(
              "Transfer Successful!",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: TelebirrColors.textDark),
            ),
            const SizedBox(height: 8),
            Text(
              "Successfully sent ${NumberFormat('#,##0.00').format(amount)} ETB to $phone.",
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, color: TelebirrColors.textMuted),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: TelebirrColors.primaryBlue,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () {
                Navigator.pop(ctx); // Close dialog
                Navigator.pop(context); // Back to Home
              },
              child: const Text("Done"),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final wallet = Provider.of<WalletProvider>(context);

    return Scaffold(
      backgroundColor: TelebirrColors.background,
      appBar: AppBar(
        title: const Text("Send Money", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: TelebirrColors.textDark,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Recipient Phone Input Card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Recipient Phone Number", style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      prefixIcon: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        margin: const EdgeInsets.only(right: 8),
                        decoration: BoxDecoration(
                          border: Border(right: BorderSide(color: Colors.grey.shade300)),
                        ),
                        child: const Center(
                          widthFactor: 1,
                          child: Text("🇪🇹 +251", style: TextStyle(fontWeight: FontWeight.bold)),
                        ),
                      ),
                      hintText: "9XXXXXXXX",
                      filled: true,
                      fillColor: TelebirrColors.background,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.contacts_rounded, color: TelebirrColors.primaryBlue),
                        onPressed: () {
                          // Demo contact picker
                          setState(() => _phoneController.text = "0922334455");
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Amount Input Card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Amount (ETB)", style: TextStyle(fontWeight: FontWeight.bold)),
                      Text(
                        "Bal: ${NumberFormat('#,##0.00').format(wallet.balance)} ETB",
                        style: const TextStyle(fontSize: 12, color: TelebirrColors.textMuted),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _amountController,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: TelebirrColors.primaryBlue),
                    decoration: InputDecoration(
                      hintText: "0.00",
                      prefixText: "ETB ",
                      filled: true,
                      fillColor: TelebirrColors.background,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  // Quick selection chips
                  Wrap(
                    spacing: 8,
                    children: _quickAmounts.map((amt) {
                      return ActionChip(
                        label: Text("${amt.toInt()} ETB"),
                        backgroundColor: TelebirrColors.background,
                        onPressed: () {
                          setState(() {
                            _amountController.text = amt.toStringAsFixed(0);
                          });
                        },
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Remark / Reason Card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Remark / Purpose (Optional)", style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _reasonController,
                    decoration: InputDecoration(
                      hintText: "e.g. Lunch, Rent, Family support",
                      filled: true,
                      fillColor: TelebirrColors.background,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            if (_error != null) ...[
              const SizedBox(height: 14),
              Text(
                _error!,
                style: const TextStyle(color: TelebirrColors.danger, fontWeight: FontWeight.w600),
                textAlign: TextAlign.center,
              ),
            ],

            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _triggerTransfer,
              style: ElevatedButton.styleFrom(
                backgroundColor: TelebirrColors.primaryBlue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                elevation: 2,
              ),
              child: const Text("Continue", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}
