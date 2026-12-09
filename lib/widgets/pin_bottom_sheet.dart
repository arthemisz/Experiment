import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/wallet_provider.dart';
import '../theme/colors.dart';

class PinBottomSheet extends StatefulWidget {
  final String title;
  final String amount;
  final Function() onSuccess;

  const PinBottomSheet({
    super.key,
    required this.title,
    required this.amount,
    required this.onSuccess,
  });

  @override
  State<PinBottomSheet> createState() => _PinBottomSheetState();
}

class _PinBottomSheetState extends State<PinBottomSheet> {
  String _enteredPin = "";
  String? _errorMessage;

  void _handleNumberPress(String digit) {
    if (_enteredPin.length < 6) {
      setState(() {
        _errorMessage = null;
        _enteredPin += digit;
      });

      if (_enteredPin.length == 6) {
        _validatePin();
      }
    }
  }

  void _handleDelete() {
    if (_enteredPin.isNotEmpty) {
      setState(() {
        _errorMessage = null;
        _enteredPin = _enteredPin.substring(0, _enteredPin.length - 1);
      });
    }
  }

  void _validatePin() {
    final wallet = Provider.of<WalletProvider>(context, listen: false);
    if (wallet.verifyPin(_enteredPin)) {
      Navigator.pop(context);
      widget.onSuccess();
    } else {
      setState(() {
        _errorMessage = "Incorrect PIN. Default demo PIN is 123456";
        _enteredPin = "";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 48,
            height: 5,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            widget.title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: TelebirrColors.textDark,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            widget.amount,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: TelebirrColors.primaryBlue,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "Enter your 6-digit telebirr PIN",
            style: TextStyle(
              fontSize: 13,
              color: TelebirrColors.textMuted,
            ),
          ),
          const SizedBox(height: 20),
          // PIN Dots
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(6, (index) {
              final isFilled = index < _enteredPin.length;
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 8),
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isFilled ? TelebirrColors.primaryBlue : Colors.grey.shade200,
                  border: Border.all(
                    color: isFilled ? TelebirrColors.primaryBlue : Colors.grey.shade400,
                    width: 1.5,
                  ),
                ),
              );
            }),
          ),
          if (_errorMessage != null) ...[
            const SizedBox(height: 12),
            Text(
              _errorMessage!,
              style: const TextStyle(color: TelebirrColors.danger, fontSize: 13),
              textAlign: TextAlign.center,
            ),
          ],
          const SizedBox(height: 24),
          // Custom Numeric Keypad
          _buildKeypad(),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _buildKeypad() {
    return Column(
      children: [
        for (var row = 0; row < 3; row++)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                for (var col = 1; col <= 3; col++)
                  _buildKeypadButton("${row * 3 + col}"),
              ],
            ),
          ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              const SizedBox(width: 72, height: 56),
              _buildKeypadButton("0"),
              InkWell(
                onTap: _handleDelete,
                borderRadius: BorderRadius.circular(28),
                child: Container(
                  width: 72,
                  height: 56,
                  alignment: Alignment.center,
                  child: const Icon(
                    Icons.backspace_outlined,
                    color: TelebirrColors.textDark,
                    size: 26,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildKeypadButton(String digit) {
    return InkWell(
      onTap: () => _handleNumberPress(digit),
      borderRadius: BorderRadius.circular(28),
      child: Container(
        width: 72,
        height: 56,
        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          borderRadius: BorderRadius.circular(28),
        ),
        alignment: Alignment.center,
        child: Text(
          digit,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: TelebirrColors.textDark,
          ),
        ),
      ),
    );
  }
}
