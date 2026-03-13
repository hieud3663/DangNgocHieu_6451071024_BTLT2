import 'package:flutter/material.dart';
import '../../../models/dashboard_item.dart';
import '../../../widget/dashboard_card.dart';
import '../5/category_menu_screen.dart';
import '../8/simple_dialog_screen.dart';
import '../1/profile_screen.dart';
import '../4/products_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      DashboardItem(
        icon: Icons.account_circle,
        iconColor: Colors.blue,
        label: 'Bài 1: Profile',
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ProfileScreen()),
        ),
      ),
      DashboardItem(
        icon: Icons.settings,
        iconColor: Colors.orange,
        label: 'Bài 4: Grid Sản Phẩm',
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ProductsScreen()),
        ),
      ),
      DashboardItem(
        icon: Icons.message,
        iconColor: Colors.green,
        label: 'Bài 5: Expansion Menu',
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const CategoryMenuScreen()),
        ),
      ),
      DashboardItem(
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
          children: items.map((item) => DashboardCard(item: item)).toList(),
        ),
      ),
    );
  }
}
