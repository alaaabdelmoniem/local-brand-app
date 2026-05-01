import 'package:flutter/material.dart';
import '../../core/theme.dart';

class OrdersView extends StatelessWidget {
  const OrdersView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              color: AppTheme.dark,
              padding: const EdgeInsets.all(20),
              width: double.infinity,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Text('← Back', style: TextStyle(color: AppTheme.pink, fontSize: 13)),
                  ),
                  const SizedBox(height: 8),
                  const Text('My Orders', style: TextStyle(fontFamily: 'Playfair Display', fontSize: 24, color: AppTheme.white)),
                  const SizedBox(height: 4),
                  const Text('Track all your purchases', style: TextStyle(color: AppTheme.gray, fontSize: 13)),
                ],
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.all(16),
              child: Row(
                children: ['All', 'Processing', 'Shipped', 'Delivered'].map((tab) {
                  final isActive = tab == 'All';
                  return Container(
                    margin: const EdgeInsets.only(right: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: isActive ? AppTheme.pink : AppTheme.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: isActive ? AppTheme.pink : AppTheme.grayLight, width: 1.5),
                    ),
                    child: Text(
                      tab,
                      style: TextStyle(
                        color: isActive ? AppTheme.white : AppTheme.dark,
                        fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                        fontSize: 13,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  _buildOrderCard(
                    id: '#ORD-1042',
                    date: 'Placed May 1, 2026',
                    statusText: 'Processing',
                    statusIcon: '⏳',
                    statusColor: AppTheme.gold,
                    statusBg: AppTheme.gold.withOpacity(0.12),
                    showProgress: true,
                  ),
                  const SizedBox(height: 12),
                  _buildOrderCard(
                    id: '#ORD-1035',
                    date: 'Placed Apr 22, 2026',
                    statusText: 'Delivered',
                    statusIcon: '✅',
                    statusColor: Colors.blue,
                    statusBg: Colors.blue.withOpacity(0.12),
                    showProgress: false,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderCard({
    required String id,
    required String date,
    required String statusText,
    required String statusIcon,
    required Color statusColor,
    required Color statusBg,
    required bool showProgress,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(id, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppTheme.dark)),
                  const SizedBox(height: 2),
                  Text(date, style: const TextStyle(color: AppTheme.gray, fontSize: 11)),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: statusBg, borderRadius: BorderRadius.circular(20)),
                child: Text('$statusIcon $statusText', style: TextStyle(color: statusColor, fontSize: 11, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network('https://images.unsplash.com/photo-1551488831-00ddcb6c6bd3?w=200&q=80', width: 56, height: 56, fit: BoxFit.cover),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Lace Cotton Blouse', style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14)),
                    SizedBox(height: 2),
                    Text('DAZY · Size XS · Pink', style: TextStyle(color: AppTheme.gray, fontSize: 12)),
                    SizedBox(height: 4),
                    Text('EGP 190', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  ],
                ),
              ),
            ],
          ),
          if (showProgress) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: AppTheme.offWhite, borderRadius: BorderRadius.circular(10)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Order Progress', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _progressStep('✓', 'Placed', true),
                      _progressLine(true),
                      _progressStep('✓', 'Confirmed', true),
                      _progressLine(false),
                      _progressStep('📦', 'Shipped', false),
                      _progressLine(false),
                      _progressStep('🏠', 'Delivered', false),
                    ],
                  ),
                ],
              ),
            ),
          ],
          if (!showProgress) ...[
             const SizedBox(height: 12),
             const Divider(color: AppTheme.grayLight),
             const SizedBox(height: 12),
             Row(
               mainAxisAlignment: MainAxisAlignment.spaceBetween,
               children: const [
                 Text('Total: EGP 348', style: TextStyle(fontWeight: FontWeight.bold)),
                 Text('Delivered Apr 25', style: TextStyle(color: AppTheme.gray, fontSize: 12)),
               ],
             )
          ],
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(backgroundColor: AppTheme.grayLight, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
                  child: const Text('Cancel Order', style: TextStyle(color: AppTheme.dark, fontSize: 13, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(backgroundColor: AppTheme.pink, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
                  child: const Text('Contact Brand', style: TextStyle(color: AppTheme.white, fontSize: 13, fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _progressStep(String icon, String label, bool isDone) {
    return Column(
      children: [
        Container(
          width: 22,
          height: 22,
          decoration: BoxDecoration(
            color: isDone ? AppTheme.pink : AppTheme.grayLight,
            shape: BoxShape.circle,
          ),
          child: Center(child: Text(icon, style: TextStyle(color: isDone ? AppTheme.white : AppTheme.dark, fontSize: 10))),
        ),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(color: isDone ? AppTheme.pink : AppTheme.gray, fontSize: 10, fontWeight: isDone ? FontWeight.bold : FontWeight.normal)),
      ],
    );
  }

  Widget _progressLine(bool isDone) {
    return Expanded(
      child: Container(
        height: 2,
        color: isDone ? AppTheme.pink : AppTheme.grayLight,
        margin: const EdgeInsets.only(bottom: 15),
      ),
    );
  }
}
