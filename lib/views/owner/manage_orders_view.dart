import 'package:flutter/material.dart';
import '../../core/theme.dart';

class ManageOrdersView extends StatelessWidget {
  const ManageOrdersView({super.key});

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
                  const Text('Manage Orders', style: TextStyle(fontFamily: 'Playfair Display', fontSize: 24, color: AppTheme.white)),
                  const SizedBox(height: 4),
                  const Text('142 total orders this month', style: TextStyle(color: AppTheme.gray, fontSize: 13)),
                ],
              ),
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.all(16),
              child: Row(
                children: ['All (142)', 'Pending (18)', 'Shipped (54)', 'Delivered (64)', 'Cancelled (6)'].map((tab) {
                  final isActive = tab.startsWith('All');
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
                  _buildManageOrderCard(
                    id: '#ORD-1042',
                    customer: 'Sara Ahmed',
                    statusText: 'Pending',
                    statusIcon: '⏳',
                    statusColor: AppTheme.gold,
                    statusBg: AppTheme.gold.withOpacity(0.12),
                    total: 'EGP 190',
                    date: 'May 1, 2026',
                    primaryAction: '✅ Confirm & Ship',
                    secondaryAction: '✏️ Edit',
                    hasCancel: true,
                  ),
                  const SizedBox(height: 12),
                  _buildManageOrderCard(
                    id: '#ORD-1041',
                    customer: 'Nadia Kamal',
                    statusText: 'Shipped',
                    statusIcon: '🚚',
                    statusColor: AppTheme.green,
                    statusBg: AppTheme.green.withOpacity(0.12),
                    total: 'EGP 298',
                    date: 'Apr 30, 2026',
                    primaryAction: '📍 Track Shipment',
                    secondaryAction: '🧾 Invoice',
                    hasCancel: false,
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildManageOrderCard({
    required String id,
    required String customer,
    required String statusText,
    required String statusIcon,
    required Color statusColor,
    required Color statusBg,
    required String total,
    required String date,
    required String primaryAction,
    required String secondaryAction,
    required bool hasCancel,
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
                  Text(id, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppTheme.gray)),
                  const SizedBox(height: 2),
                  Text(customer, style: const TextStyle(color: AppTheme.dark, fontSize: 13, fontWeight: FontWeight.w500)),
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
                    Text('Size: XS · Pink · Qty: 1', style: TextStyle(color: AppTheme.gray, fontSize: 12)),
                    SizedBox(height: 4),
                    Text('EGP 190', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(color: AppTheme.grayLight),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Total: $total', style: const TextStyle(fontWeight: FontWeight.bold)),
              Text('📅 $date', style: const TextStyle(color: AppTheme.gray, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(backgroundColor: AppTheme.pink, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
                  child: Text(primaryAction, style: const TextStyle(color: AppTheme.white, fontSize: 12, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(backgroundColor: AppTheme.grayLight, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
                  child: Text(secondaryAction, style: const TextStyle(color: AppTheme.dark, fontSize: 12, fontWeight: FontWeight.bold)),
                ),
              ),
              if (hasCancel) ...[
                const SizedBox(width: 8),
                Expanded(
                  flex: 0,
                  child: TextButton(
                    onPressed: () {},
                    style: TextButton.styleFrom(backgroundColor: AppTheme.pink.withOpacity(0.1), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
                    child: const Text('✕ Cancel', style: TextStyle(color: AppTheme.pink, fontSize: 12, fontWeight: FontWeight.bold)),
                  ),
                ),
              ]
            ],
          ),
        ],
      ),
    );
  }
}
