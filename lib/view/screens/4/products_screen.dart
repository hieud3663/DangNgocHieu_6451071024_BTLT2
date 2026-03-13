import 'package:flutter/material.dart';
import '../../../models/product.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  static const List<Product> _products = [
    Product(name: 'Tai nghe Sony',    price: '1.290.000 ₫', image: 'assets/images/sony_headphone.jpg'),
    Product(name: 'Đồng hồ Casio',   price: '2.450.000 ₫', image: 'assets/images/casio_watch.jpg'),
    Product(name: 'Giày Nike',        price: '1.890.000 ₫', image: 'assets/images/nike_shoes.jpg'),
    Product(name: 'Balo Adidas',      price: '950.000 ₫',   image: 'assets/images/adidas_bag.jpg'),
    Product(name: 'Kính mắt Ray-Ban', price: '3.200.000 ₫', image: 'assets/images/rayban_glasses.webp'),
    Product(name: 'Áo khoác Uniqlo',  price: '790.000 ₫',   image: 'assets/images/uniqlo_jacket.jpg'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sản Phẩm'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(12),
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.75,
        children: _products.map((product) {
          return GridTile(
            footer: GridTileBar(
              backgroundColor: Colors.black54,
              title: Text(
                product.name,
                style: const TextStyle(fontSize: 13),
              ),
              subtitle: Text(
                product.price,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.greenAccent,
                ),
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset(
                product.image,
                fit: BoxFit.cover,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
