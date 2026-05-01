import 'package:flutter/material.dart';
import '../../core/theme.dart';
import '../../viewmodels/notification_viewmodel.dart';
import 'package:provider/provider.dart';
import 'manage_orders_view.dart';
import 'notifications_list_view.dart';
import 'add_product_view.dart';

class OwnerDashboardView extends StatelessWidget {
  const OwnerDashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildHeader(context),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildSalesChart(),
                    const SizedBox(height: 16),
                    _buildMyProducts(context),
                    const SizedBox(height: 16),
                    _buildRecentOrders(context),
                    const SizedBox(height: 16),
                    _buildSettings(),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppTheme.dark, Color(0xFF1A1A2E)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              RichText(
                text: TextSpan(
                  style: const TextStyle(
                    fontFamily: 'Playfair Display',
                    fontSize: 18,
                    color: AppTheme.white,
                  ),
                  children: [
                    const TextSpan(text: 'lo'),
                    TextSpan(
                      text: 'k',
                      style: const TextStyle(color: AppTheme.pink),
                    ),
                    const TextSpan(text: 'al '),
                    const TextSpan(
                      text: '· Brand Portal',
                      style: TextStyle(
                        fontFamily: 'DM Sans',
                        fontSize: 11,
                        color: AppTheme.gray,
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  _buildNotificationIcon(context),
                  const SizedBox(width: 16),
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const Text(
                      '← Back',
                      style: TextStyle(color: AppTheme.pink, fontSize: 13),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Text(
            'Hey, Dazy 👋',
            style: TextStyle(
              fontFamily: 'Playfair Display',
              fontSize: 24,
              color: AppTheme.white,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            "Here's how your brand is doing today",
            style: TextStyle(color: AppTheme.gray, fontSize: 13),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _statCard('EGP 24.5K', 'Revenue', '↑ 18% this month'),
              ),
              const SizedBox(width: 10),
              Expanded(child: _statCard('142', 'Orders', '↑ 9% this week')),
              const SizedBox(width: 10),
              Expanded(child: _statCard('6M', 'Followers', '↑ 2.3K new')),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statCard(String val, String lbl, String chg) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            val,
            style: const TextStyle(
              color: AppTheme.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 3),
          Text(lbl, style: const TextStyle(color: AppTheme.gray, fontSize: 11)),
          const SizedBox(height: 4),
          Text(
            chg,
            style: const TextStyle(color: AppTheme.green, fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget _buildSalesChart() {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _scHead('📊 Sales Overview', subTitle: 'Last 7 days'),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                SizedBox(
                  height: 80,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      _chartBar(0.45),
                      _chartBar(0.62),
                      _chartBar(0.38),
                      _chartBar(0.80),
                      _chartBar(0.55),
                      _chartBar(0.90),
                      _chartBar(0.70),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun']
                      .map(
                        (d) => Expanded(
                          child: Text(
                            d,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: AppTheme.gray,
                              fontSize: 11,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _chartBar(double heightFactor) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: FractionallySizedBox(
          alignment: Alignment.bottomCenter,
          heightFactor: heightFactor,
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppTheme.pinkLight, AppTheme.pink],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: BorderRadius.vertical(top: Radius.circular(4)),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMyProducts(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _scHead(
            '🛍 My Products',
            btnLabel: '+ Add',
            onBtnTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AddProductView()),
              );
            },
          ),
          _productRow(
            'https://images.unsplash.com/photo-1551488831-00ddcb6c6bd3?w=200&q=80',
            'Lace Cotton Blouse',
            'EGP 190 · 47 sold',
            '✓ 32 left',
            true,
          ),
          _productRow(
            'https://images.unsplash.com/photo-1583743814966-8936f5b7be1a?w=200&q=80',
            'Oversized Cotton Tee',
            'EGP 149 · 63 sold',
            '⚠ 5 left',
            false,
          ),
          _productRow(
            'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=200&q=80',
            'Red Sneakers',
            'EGP 350 · 21 sold',
            '✓ 18 left',
            true,
            isLast: true,
          ),
        ],
      ),
    );
  }

  Widget _productRow(
    String img,
    String title,
    String sub,
    String stock,
    bool stockOk, {
    bool isLast = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : const Border(bottom: BorderSide(color: AppTheme.grayLight)),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(img, width: 52, height: 52, fit: BoxFit.cover),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  sub,
                  style: const TextStyle(color: AppTheme.gray, fontSize: 12),
                ),
              ],
            ),
          ),
          Text(
            stock,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              color: stockOk ? AppTheme.green : AppTheme.gold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentOrders(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _scHead(
            '📦 Recent Orders',
            btnLabel: 'Manage',
            onBtnTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ManageOrdersView(),
                ),
              );
            },
          ),
          _orderRow(
            '📦',
            '#ORD-1042 · Sara A.',
            'Lace Cotton Blouse × 1',
            'Pending',
            AppTheme.gold,
            AppTheme.gold.withOpacity(0.15),
          ),
          _orderRow(
            '🚚',
            '#ORD-1041 · Nadia K.',
            'Oversized Tee × 2',
            'Shipped',
            AppTheme.green,
            AppTheme.green.withOpacity(0.15),
            isLast: true,
          ),
        ],
      ),
    );
  }

  Widget _orderRow(
    String icon,
    String title,
    String sub,
    String status,
    Color sColor,
    Color sBg, {
    bool isLast = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : const Border(bottom: BorderSide(color: AppTheme.grayLight)),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: sBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text(icon, style: const TextStyle(fontSize: 20)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  sub,
                  style: const TextStyle(color: AppTheme.gray, fontSize: 12),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: sBg,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              status,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 11,
                color: sColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettings() {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _scHead('⚙️ Store Settings'),
          _toggleRow('Flash Sale Active', 'Currently 60% off', true),
          _toggleRow('Accept Orders', 'Open for business', true),
          _toggleRow('Auto-Reply DMs', 'Bot enabled', false, isLast: true),
        ],
      ),
    );
  }

  Widget _toggleRow(
    String title,
    String sub,
    bool isOn, {
    bool isLast = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        border: isLast
            ? null
            : const Border(bottom: BorderSide(color: AppTheme.grayLight)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                sub,
                style: const TextStyle(color: AppTheme.gray, fontSize: 12),
              ),
            ],
          ),
          Switch(value: isOn, onChanged: (v) {}, activeColor: AppTheme.pink),
        ],
      ),
    );
  }

  Widget _scHead(
    String title, {
    String? subTitle,
    String? btnLabel,
    VoidCallback? onBtnTap,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppTheme.grayLight)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
              color: AppTheme.dark,
            ),
          ),
          if (subTitle != null)
            Text(
              subTitle,
              style: const TextStyle(color: AppTheme.gray, fontSize: 12),
            ),
          if (btnLabel != null)
            GestureDetector(
              onTap: onBtnTap,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.pink,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  btnLabel,
                  style: const TextStyle(
                    color: AppTheme.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildNotificationIcon(BuildContext context) {
    final unreadCount = context.watch<NotificationViewModel>().unreadCount;
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const NotificationsListView(),
          ),
        );
      },
      child: Stack(
        children: [
          const Icon(
            Icons.notifications_outlined,
            color: AppTheme.white,
            size: 24,
          ),
          if (unreadCount > 0)
            Positioned(
              right: 0,
              top: 0,
              child: Container(
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  color: AppTheme.pink,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppTheme.dark, width: 1.5),
                ),
                constraints: const BoxConstraints(minWidth: 14, minHeight: 14),
                child: Text(
                  unreadCount > 9 ? '9+' : '$unreadCount',
                  style: const TextStyle(
                    color: AppTheme.white,
                    fontSize: 8,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
