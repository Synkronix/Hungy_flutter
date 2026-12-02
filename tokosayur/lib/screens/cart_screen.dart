import 'package:flutter/material.dart';
import '../models/cart.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  void hapusItem(int index) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Hapus item ini dari keranjang?'),
              const SizedBox(height: 12.0),
              ElevatedButton(
                child: const Text('Hapus'),
                onPressed: () {
                  setState(() {
                    keranjang.removeAt(index);
                  });
                  Navigator.pop(context);
                },
              ),
              TextButton(
                child: const Text('Batal'),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
        );
      },
    );
  }

  void bayar() {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.shopping_bag_rounded,
                size: 64.0,
                color: Colors.green,
              ),
              const SizedBox(height: 12.0),
              const Text(
                'Lanjut ke pembayaran?',
                style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 16.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Batal'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        keranjang.clear();
                      });
                      Navigator.pop(context);
                      ScaffoldMessenger.of(this.context).showSnackBar(
                        const SnackBar(content: Text('Pembayaran berhasil!')),
                      );
                    },
                    child: const Text('Lanjut'),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: keranjang.isEmpty,
      onPopInvokedWithResult: (bool didPop, Object? result) async {
        if (didPop) return;
        final bool? keluar = await showDialog<bool>(
          context: context,
          builder: (BuildContext dialogContext) => AlertDialog(
            title: const Text('Konfirmasi'),
            content: const Text('Tinggalkan keranjang?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, false),
                child: const Text('Batal'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, true),
                child: const Text('Ya'),
              ),
            ],
          ),
        );
        if (keluar == true && context.mounted) {
          Navigator.pop(context);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Keranjang'),
          backgroundColor: Colors.green,
        ),
        body: ListView.builder(
          itemCount: keranjang.length,
          itemBuilder: (context, index) {
            return ListTile(
              title: Text(keranjang[index].name),
              subtitle: Text('Rp ${keranjang[index].price}'),
              trailing: IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () {
                  hapusItem(index);
                },
              ),
            );
          },
        ),
        floatingActionButton: FloatingActionButton.extended(
          label: const Text('Bayar'),
          icon: const Icon(Icons.payment),
          onPressed: () {
            bayar();
          },
        ),
      ),
    );
  }
}
