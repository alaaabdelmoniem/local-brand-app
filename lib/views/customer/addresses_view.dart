import 'package:flutter/material.dart';
import '../../core/theme.dart';
import 'add_address_view.dart';

class AddressesView extends StatelessWidget {
  const AddressesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('My Addresses', style: TextStyle(fontFamily: 'Playfair Display', fontWeight: FontWeight.bold)),
        backgroundColor: AppTheme.white,
        foregroundColor: AppTheme.dark,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildAddressCard(
              title: 'Home',
              address: '123 Maadi Nile View, Road 9, Apartment 4B',
              city: 'Cairo, Egypt',
              phone: '010 1234 5678',
              isDefault: true,
            ),
            const SizedBox(height: 16),
            _buildAddressCard(
              title: 'Work',
              address: 'Building 14, Smart Village, KM 28 Cairo-Alex Desert Road',
              city: 'Giza, Egypt',
              phone: '012 8765 4321',
              isDefault: false,
            ),
            const SizedBox(height: 24),
            _buildAddAddressButton(context),
          ],
        ),
      ),
    );
  }

  Widget _buildAddressCard({
    required String title,
    required String address,
    required String city,
    required String phone,
    bool isDefault = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isDefault ? AppTheme.pink : AppTheme.grayLight, width: isDefault ? 2 : 1.5),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(title == 'Home' ? Icons.home_outlined : Icons.work_outline, color: isDefault ? AppTheme.pink : AppTheme.dark, size: 20),
                  const SizedBox(width: 10),
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: AppTheme.dark)),
                ],
              ),
              if (isDefault)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: AppTheme.pink, borderRadius: BorderRadius.circular(12)),
                  child: const Text('DEFAULT', style: TextStyle(color: AppTheme.white, fontSize: 10, fontWeight: FontWeight.bold)),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Text(address, style: const TextStyle(color: AppTheme.dark, fontSize: 14, height: 1.5)),
          Text(city, style: const TextStyle(color: AppTheme.gray, fontSize: 13)),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.phone_outlined, color: AppTheme.gray, size: 16),
              const SizedBox(width: 8),
              Text(phone, style: const TextStyle(color: AppTheme.gray, fontSize: 13)),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              _actionBtn('Edit', Icons.edit_outlined),
              const SizedBox(width: 16),
              _actionBtn('Delete', Icons.delete_outline, isDanger: true),
            ],
          ),
        ],
      ),
    );
  }

  Widget _actionBtn(String label, IconData icon, {bool isDanger = false}) {
    return Row(
      children: [
        Icon(icon, color: isDanger ? Colors.red.withOpacity(0.7) : AppTheme.pink, size: 16),
        const SizedBox(width: 6),
        Text(label, style: TextStyle(color: isDanger ? Colors.red.withOpacity(0.7) : AppTheme.pink, fontSize: 13, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildAddAddressButton(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => const AddAddressView()));
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: AppTheme.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppTheme.pink.withOpacity(0.3), style: BorderStyle.solid, width: 1.5),
        ),
        child: Column(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(color: AppTheme.pink.withOpacity(0.1), shape: BoxShape.circle),
              child: const Icon(Icons.add_location_alt_outlined, color: AppTheme.pink, size: 22),
            ),
            const SizedBox(height: 12),
            const Text('Add New Address', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: AppTheme.dark)),
            const Text('Ship to a different location', style: TextStyle(color: AppTheme.gray, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
