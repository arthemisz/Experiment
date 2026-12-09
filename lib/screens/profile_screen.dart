import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/wallet_provider.dart';
import '../theme/colors.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wallet = Provider.of<WalletProvider>(context);

    return Scaffold(
      backgroundColor: TelebirrColors.background,
      appBar: AppBar(
        title: const Text("My Account", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: TelebirrColors.textDark,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Profile Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 34,
                    backgroundColor: TelebirrColors.primaryBlue.withOpacity(0.1),
                    child: const Text(
                      "AB",
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: TelebirrColors.primaryBlue),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          wallet.userName,
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: TelebirrColors.textDark),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          wallet.phoneNumber,
                          style: const TextStyle(color: TelebirrColors.textMuted, fontSize: 13),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: TelebirrColors.accentGreen.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.verified_rounded, size: 14, color: TelebirrColors.accentGreen),
                              SizedBox(width: 4),
                              Text(
                                "KYC Level 2 Verified",
                                style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF5B8910)),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Daily Limit Section
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Daily Transaction Limit", style: TextStyle(fontWeight: FontWeight.bold)),
                      Text("75,000 ETB / Day", style: TextStyle(fontWeight: FontWeight.bold, color: TelebirrColors.primaryBlue)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  LinearProgressIndicator(
                    value: 0.12,
                    backgroundColor: Colors.grey.shade200,
                    color: TelebirrColors.primaryBlue,
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  const SizedBox(height: 6),
                  const Text("Used today: 400.00 ETB (Remaining: 74,600.00 ETB)", style: TextStyle(fontSize: 11, color: TelebirrColors.textMuted)),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Settings Menu
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  _buildMenuItem(Icons.language_rounded, "Language", "English (US) / አማርኛ"),
                  const Divider(height: 1),
                  _buildMenuItem(Icons.lock_reset_rounded, "Change PIN", "Update 6-digit transaction PIN"),
                  const Divider(height: 1),
                  _buildMenuItem(Icons.fingerprint_rounded, "Biometric Login", "Enabled"),
                  const Divider(height: 1),
                  _buildMenuItem(Icons.help_outline_rounded, "Ethio Telecom Customer Service", "Call 994"),
                  const Divider(height: 1),
                  _buildMenuItem(Icons.privacy_tip_outlined, "Terms & Privacy Policy", "Version 1.0.0"),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Logout Button
            OutlinedButton.icon(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (route) => false,
                );
              },
              icon: const Icon(Icons.logout_rounded, color: TelebirrColors.danger),
              label: const Text("Log Out", style: TextStyle(color: TelebirrColors.danger, fontWeight: FontWeight.bold)),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                side: const BorderSide(color: TelebirrColors.danger),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String title, String subtitle) {
    return ListTile(
      leading: Icon(icon, color: TelebirrColors.primaryBlue),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
      subtitle: Text(subtitle, style: const TextStyle(fontSize: 12, color: TelebirrColors.textMuted)),
      trailing: const Icon(Icons.chevron_right, color: TelebirrColors.textLight),
      onTap: () {},
    );
  }
}
