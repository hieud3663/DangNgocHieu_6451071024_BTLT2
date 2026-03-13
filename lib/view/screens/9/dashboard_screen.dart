import 'package:flutter/material.dart';
import '../5/category_menu_screen.dart';
import '../8/simple_dialog_screen.dart';
import '../1/profile_screen.dart';
import '../4/products_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      _DashboardItem(
        icon: Icons.account_circle,
        iconColor: Colors.blue,
        label: 'Bài 1: Profile',
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ProfileScreen()),
        ),
      ),
      
      _DashboardItem(
        icon: Icons.settings,
        iconColor: Colors.orange,
        label: 'Bài 4: Grid Sản Phẩm',
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ProductsScreen()),
        ),
      ),

      _DashboardItem(
        icon: Icons.message,
        iconColor: Colors.green,
        label: 'Bài 5: Expansion Menu',
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const CategoryMenuScreen()),
        ),
      ),
      
      _DashboardItem(
        icon: Icons.notifications_active,
        iconColor: Colors.purple,
        label: 'Bài 8: Simple Dialog',
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const SimpleDialogScreen()),
        ),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: items.map((item) => _buildCard(item)).toList(),
        ),
      ),
    );
  }

  Widget _buildCard(_DashboardItem item) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: item.onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(item.icon, size: 64, color: item.iconColor),
            const SizedBox(height: 12),
            Text(
              item.label,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardItem {
  final IconData icon;
  final Color iconColor;
  final String label;
  final VoidCallback onTap;

  const _DashboardItem({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.onTap,
  });
}
