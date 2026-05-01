import 'package:flutter/material.dart';
import '../../core/theme.dart';

class PaymentMethodsView extends StatelessWidget {
  const PaymentMethodsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('Payment Methods', style: TextStyle(fontFamily: 'Playfair Display', fontWeight: FontWeight.bold)),
        backgroundColor: AppTheme.white,
        foregroundColor: AppTheme.dark,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Saved Cards', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppTheme.dark)),
            const SizedBox(height: 16),
            _buildCreditCard('Sara Ahmed', '**** **** **** 4242', '12/26', 'Visa', const Color(0xFF1A1A2E)),
            const SizedBox(height: 12),
            _buildCreditCard('Sara Ahmed', '**** **** **** 5588', '08/25', 'Mastercard', const Color(0xFF4A0E0E)),
            const SizedBox(height: 24),
            _buildAddMethod(context, Icons.add_card_outlined, 'Add New Card', 'Credit or debit card'),
            const SizedBox(height: 32),
            const Text('Local Wallets', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppTheme.dark)),
            const SizedBox(height: 16),
            _buildWalletItem('Vodafone Cash', '010 **** 4567', 'https://upload.wikimedia.org/wikipedia/commons/thumb/a/af/Vodafone_Logo.svg/1024px-Vodafone_Logo.svg.png'),
            const SizedBox(height: 12),
            _buildWalletItem('InstaPay', '@sara_ahmed', 'https://instapay.eg/assets/images/instapay-logo.png'),
            const SizedBox(height: 32),
            _buildAddMethod(context, Icons.account_balance_wallet_outlined, 'Link New Wallet', 'Digital wallets & UPI'),
          ],
        ),
      ),
    );
  }

  Widget _buildCreditCard(String name, String number, String expiry, String type, Color bgColor) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: bgColor.withOpacity(0.3), blurRadius: 12, offset: const Offset(0, 6)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(type, style: const TextStyle(color: AppTheme.white, fontSize: 18, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
              const Icon(Icons.contactless, color: AppTheme.white, size: 24),
            ],
          ),
          const SizedBox(height: 32),
          Text(number, style: const TextStyle(color: AppTheme.white, fontSize: 20, letterSpacing: 2, fontWeight: FontWeight.w500)),
          const SizedBox(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('CARD HOLDER', style: TextStyle(color: Colors.white60, fontSize: 10, letterSpacing: 1)),
                  const SizedBox(height: 4),
                  Text(name.toUpperCase(), style: const TextStyle(color: AppTheme.white, fontSize: 14, fontWeight: FontWeight.bold)),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('EXPIRES', style: TextStyle(color: Colors.white60, fontSize: 10, letterSpacing: 1)),
                  const SizedBox(height: 4),
                  Text(expiry, style: const TextStyle(color: AppTheme.white, fontSize: 14, fontWeight: FontWeight.bold)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildWalletItem(String name, String detail, String logoUrl) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.grayLight, width: 1.5),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppTheme.grayLight.withOpacity(0.5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: logoUrl.contains('http') 
              ? Image.network(logoUrl, fit: BoxFit.contain, errorBuilder: (c, e, s) => const Icon(Icons.account_balance_wallet, color: AppTheme.pink))
              : const Icon(Icons.account_balance_wallet, color: AppTheme.pink),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: AppTheme.dark)),
                const SizedBox(height: 2),
                Text(detail, style: const TextStyle(color: AppTheme.gray, fontSize: 13)),
              ],
            ),
          ),
          const Icon(Icons.check_circle, color: Colors.green, size: 20),
        ],
      ),
    );
  }

  Widget _buildAddMethod(BuildContext context, IconData icon, String title, String subtitle) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.pink.withOpacity(0.3), width: 1, style: BorderStyle.solid),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(color: AppTheme.pink.withOpacity(0.1), shape: BoxShape.circle),
            child: Icon(icon, color: AppTheme.pink, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: AppTheme.dark)),
                Text(subtitle, style: const TextStyle(color: AppTheme.gray, fontSize: 12)),
              ],
            ),
          ),
          const Icon(Icons.add, color: AppTheme.pink, size: 20),
        ],
      ),
    );
  }
}
