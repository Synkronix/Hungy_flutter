import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final String namaPengguna =
        (ModalRoute.of(context)?.settings.arguments as String?) ?? 'Pengguna';

    return Scaffold(
      appBar: AppBar(
        title: Text('Selamat datang, $namaPengguna'),
        backgroundColor: Colors.green,
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.shopping_bag),
            tooltip: 'Keranjang Belanja',
            onPressed: () {
              Navigator.pushNamed(context, '/cart');
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(products[index].name),
            subtitle: Text('Rp ${products[index].price}'),
            onTap: () {
              Navigator.pushNamed(
                context,
                '/detail',
                arguments: products[index],
              );
            },
          );
        },
      ),
    );
  }
}
