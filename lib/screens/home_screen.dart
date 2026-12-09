import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../providers/wallet_provider.dart';
import '../theme/colors.dart';
import 'send_money_screen.dart';
import 'airtime_screen.dart';
import 'receive_qr_screen.dart';
import 'transactions_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wallet = Provider.of<WalletProvider>(context);
    final currencyFormatter = NumberFormat("#,##0.00", "en_US");

    return Scaffold(
      backgroundColor: TelebirrColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Custom Telebirr Top Bar
              _buildTopBar(context, wallet),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    const SizedBox(height: 12),
                    // Balance Card
                    _buildBalanceCard(wallet, currencyFormatter),
                    const SizedBox(height: 20),

                    // Quick Actions Grid (Send, Airtime, Pay, Cash out, QR)
                    _buildActionsGrid(context),
                    const SizedBox(height: 20),

                    // Promo Banner
                    _buildPromoBanner(),
                    const SizedBox(height: 24),

                    // Recent Transactions Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Recent Transactions",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: TelebirrColors.textDark,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const TransactionsScreen()),
                            );
                          },
                          child: const Text(
                            "See All",
                            style: TextStyle(
                              color: TelebirrColors.primaryBlue,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),

                    // Transactions List
                    _buildTransactionsList(wallet, currencyFormatter),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context, WalletProvider wallet) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: TelebirrColors.primaryBlue.withOpacity(0.1),
                child: const Text(
                  "AB",
                  style: TextStyle(
                    color: TelebirrColors.primaryBlue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Hello, ${wallet.userName}",
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: TelebirrColors.textDark,
                    ),
                  ),
                  Text(
                    wallet.phoneNumber,
                    style: const TextStyle(
                      fontSize: 12,
                      color: TelebirrColors.textMuted,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.qr_code_scanner, color: TelebirrColors.primaryBlue),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Camera QR Scanner triggered")),
                  );
                },
              ),
              IconButton(
                icon: const Icon(Icons.notifications_none_outlined, color: TelebirrColors.textDark),
                onPressed: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBalanceCard(WalletProvider wallet, NumberFormat formatter) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [TelebirrColors.primaryBlue, TelebirrColors.primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: TelebirrColors.primaryBlue.withOpacity(0.25),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Available Balance",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
              IconButton(
                icon: Icon(
                  wallet.isBalanceVisible ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                  color: Colors.white70,
                  size: 20,
                ),
                onPressed: wallet.toggleBalanceVisibility,
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            wallet.isBalanceVisible ? "${formatter.format(wallet.balance)} ETB" : "••••••• ETB",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "A/C: ${wallet.accountNumber}",
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                ),
                const Row(
                  children: [
                    Icon(Icons.shield_outlined, color: TelebirrColors.accentGreen, size: 16),
                    SizedBox(width: 4),
                    Text(
                      "Level 2 Verified",
                      style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionsGrid(BuildContext context) {
    final actions = [
      {
        "title": "Send Money",
        "icon": Icons.send_rounded,
        "color": const Color(0xFF005BAC),
        "onTap": () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SendMoneyScreen())),
      },
      {
        "title": "Buy Airtime",
        "icon": Icons.phone_android_rounded,
        "color": const Color(0xFF86BC25),
        "onTap": () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AirtimeScreen())),
      },
      {
        "title": "Receive QR",
        "icon": Icons.qr_code_rounded,
        "color": const Color(0xFF00A3E0),
        "onTap": () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ReceiveQrScreen())),
      },
      {
        "title": "Pay Bill",
        "icon": Icons.receipt_long_rounded,
        "color": const Color(0xFFF59E0B),
        "onTap": () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Utility bill payments (EEU, Water, Traffic)")),
            ),
      },
      {
        "title": "Cash Out",
        "icon": Icons.account_balance_wallet_rounded,
        "color": const Color(0xFF8B5CF6),
        "onTap": () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Withdraw from Agent or ATM")),
            ),
      },
      {
        "title": "Deposit",
        "icon": Icons.add_circle_outline_rounded,
        "color": const Color(0xFF10B981),
        "onTap": () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Bank to Telebirr transfer")),
            ),
      },
    ];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: actions.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          childAspectRatio: 1.05,
        ),
        itemBuilder: (context, index) {
          final item = actions[index];
          return InkWell(
            onTap: item["onTap"] as void Function()?,
            borderRadius: BorderRadius.circular(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: (item["color"] as Color).withOpacity(0.12),
                  child: Icon(item["icon"] as IconData, color: item["color"] as Color, size: 24),
                ),
                const SizedBox(height: 8),
                Text(
                  item["title"] as String,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: TelebirrColors.textDark,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildPromoBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF86BC25), Color(0xFF6AA21C)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.card_giftcard, color: Colors.white, size: 28),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Ethio Telecom 10% Cash Back",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  "Buy airtime via telebirr and get 10% instant package bonus!",
                  style: TextStyle(color: Colors.white, fontSize: 11),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionsList(WalletProvider wallet, NumberFormat formatter) {
    if (wallet.transactions.isEmpty) {
      return const Center(child: Text("No transactions yet"));
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: wallet.transactions.take(4).length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final tx = wallet.transactions[index];
        final isCredit = tx.isCredit;

        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
          ),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: isCredit
                  ? TelebirrColors.success.withOpacity(0.12)
                  : TelebirrColors.primaryBlue.withOpacity(0.12),
              child: Icon(
                isCredit ? Icons.arrow_downward_rounded : Icons.arrow_upward_rounded,
                color: isCredit ? TelebirrColors.success : TelebirrColors.primaryBlue,
              ),
            ),
            title: Text(
              tx.title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            subtitle: Text(
              tx.subtitle,
              style: const TextStyle(fontSize: 12, color: TelebirrColors.textMuted),
            ),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  "${isCredit ? '+' : '-'}${formatter.format(tx.amount)} ETB",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                    color: isCredit ? TelebirrColors.success : TelebirrColors.danger,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  DateFormat("MMM d, HH:mm").format(tx.timestamp),
                  style: const TextStyle(fontSize: 11, color: TelebirrColors.textMuted),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
