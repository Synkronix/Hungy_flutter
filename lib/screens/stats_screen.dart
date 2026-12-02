import 'package:flutter/material.dart';
import '../models/transaction.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final transactions = ModalRoute.of(context)!.settings.arguments as List<Transaction>;
    
    final Map<String, double> categoryTotals = {};
    for (var tx in transactions) {
      categoryTotals.update(tx.category, (value) => value + tx.amount, ifAbsent: () => tx.amount);
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Statistik Budget')),
      body: ListView(
        children: categoryTotals.entries.map((entry) {
          return ListTile(
            title: Text(entry.key),
            trailing: Text('Rp ${entry.value}', style: const TextStyle(fontWeight: FontWeight.bold)),
          );
        }).toList(),
      ),
    );
  }
}
