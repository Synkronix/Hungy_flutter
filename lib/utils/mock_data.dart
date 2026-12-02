import '../models/transaction.dart';

List<Transaction> mockTransactions = [
  Transaction(
    id: '1',
    title: 'Nasi Goreng',
    amount: 25000,
    category: 'Makan',
    date: DateTime.now(),
  ),
  Transaction(
    id: '2',
    title: 'Kopi Susu',
    amount: 15000,
    category: 'Minum',
    date: DateTime.now(),
  ),
  Transaction(
    id: '3',
    title: 'Cemilan Keripik',
    amount: 10000,
    category: 'Cemilan',
    date: DateTime.now(),
  ),
];
