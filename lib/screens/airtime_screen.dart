import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../providers/wallet_provider.dart';
import '../theme/colors.dart';
import '../widgets/pin_bottom_sheet.dart';

class AirtimeScreen extends StatefulWidget {
  const AirtimeScreen({super.key});

  @override
  State<AirtimeScreen> createState() => _AirtimeScreenState();
}

class _AirtimeScreenState extends State<AirtimeScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _phoneController = TextEditingController(text: "0911234567");
  final TextEditingController _customAmountController = TextEditingController();

  final List<double> _standardRecharges = [10, 25, 50, 100, 200, 500];

  final List<Map<String, dynamic>> _dataPackages = [
    {"name": "Daily 200MB", "price": 10.0, "validity": "24 Hours"},
    {"name": "Daily 500MB + 20min", "price": 25.0, "validity": "24 Hours"},
    {"name": "Weekly 1.5GB", "price": 75.0, "validity": "7 Days"},
    {"name": "Weekly 4GB Unlimited Night", "price": 150.0, "validity": "7 Days"},
    {"name": "Monthly 10GB Data", "price": 350.0, "validity": "30 Days"},
    {"name": "Monthly 30GB Super Data", "price": 800.0, "validity": "30 Days"},
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  void _confirmPurchase(double amount, String packageTitle) {
    final phone = _phoneController.text.trim();
    final wallet = Provider.of<WalletProvider>(context, listen: false);

    if (amount > wallet.balance) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Insufficient Telebirr balance")),
      );
      return;
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => PinBottomSheet(
        title: "Confirm Airtime Top-Up",
        amount: "${NumberFormat('#,##0.00').format(amount)} ETB",
        onSuccess: () {
          wallet.buyAirtime(
            targetPhone: phone,
            amount: amount,
            packageTitle: packageTitle,
          );

          showDialog(
            context: context,
            builder: (dCtx) => AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.check_circle_rounded, color: TelebirrColors.accentGreen, size: 54),
                  const SizedBox(height: 16),
                  const Text("Recharge Successful!", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  const SizedBox(height: 8),
                  Text("You recharged $amount ETB for $phone."),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(dCtx);
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: TelebirrColors.primaryBlue,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text("Done"),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TelebirrColors.background,
      appBar: AppBar(
        title: const Text("Buy Airtime & Packages", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: TelebirrColors.textDark,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          labelColor: TelebirrColors.primaryBlue,
          unselectedLabelColor: TelebirrColors.textMuted,
          indicatorColor: TelebirrColors.primaryBlue,
          tabs: const [
            Tab(text: "Direct Airtime"),
            Tab(text: "Internet Packages"),
          ],
        ),
      ),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            child: TextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: "Phone Number",
                prefixIcon: const Icon(Icons.phone, color: TelebirrColors.primaryBlue),
                filled: true,
                fillColor: TelebirrColors.background,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildDirectAirtimeTab(),
                _buildPackagesTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDirectAirtimeTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text("Select Airtime Amount", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _standardRecharges.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.6,
            ),
            itemBuilder: (context, index) {
              final amt = _standardRecharges[index];
              return InkWell(
                onTap: () => _confirmPurchase(amt, "Direct Airtime Top-up"),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: TelebirrColors.border),
                  ),
                  child: Center(
                    child: Text(
                      "${amt.toInt()} ETB",
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: TelebirrColors.primaryBlue),
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 24),
          const Text("Or enter custom amount:", style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 10),
          TextField(
            controller: _customAmountController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: "Enter amount (Min 5 ETB)",
              prefixText: "ETB ",
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              final amt = double.tryParse(_customAmountController.text);
              if (amt != null && amt >= 5) {
                _confirmPurchase(amt, "Direct Airtime Top-up");
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: TelebirrColors.primaryBlue,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text("Proceed to Recharge", style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildPackagesTab() {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: _dataPackages.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final pkg = _dataPackages[index];
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: TelebirrColors.border),
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            leading: CircleAvatar(
              backgroundColor: TelebirrColors.accentGreen.withOpacity(0.15),
              child: const Icon(Icons.wifi_tethering, color: TelebirrColors.accentGreen),
            ),
            title: Text(pkg["name"] as String, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text("Validity: ${pkg['validity']}", style: const TextStyle(color: TelebirrColors.textMuted, fontSize: 12)),
            trailing: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: TelebirrColors.primaryBlue,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              onPressed: () => _confirmPurchase(pkg["price"] as double, pkg["name"] as String),
              child: Text("${(pkg['price'] as double).toInt()} ETB"),
            ),
          ),
        );
      },
    );
  }
}
