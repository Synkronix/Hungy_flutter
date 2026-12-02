import 'package:flutter/material.dart';
import '../models/loan.dart';
import '../utils/app_data.dart';
import '../utils/notifier.dart';

class LoanHistoryScreen extends StatefulWidget {
  const LoanHistoryScreen({super.key});

  @override
  State<LoanHistoryScreen> createState() => _LoanHistoryScreenState();
}

class _LoanHistoryScreenState extends State<LoanHistoryScreen> {
  void _returnBookWithUndo(int index, Loan loan) {
    setState(() {
      AppData.activeLoans.removeAt(index);
      loan.book.isAvailable = true;
    });

    Notifier.showUndoSnackBar(
      context,
      'Buku "${loan.book.title}" telah dikembalikan.',
      () {
        if (!mounted) return;
        setState(() {
          loan.book.isAvailable = false;
          final int insertIndex = index <= AppData.activeLoans.length
              ? index
              : AppData.activeLoans.length;
          AppData.activeLoans.insert(insertIndex, loan);
        });
      },
    );
  }

  Future<void> _showLoanDetailSheet(Loan loan) async {
    await showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext sheetContext) {
        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                loan.book.title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text('Penulis: ${loan.book.author}'),
              Text('Tanggal Pinjam: ${AppData.formatDate(loan.startDate)}'),
              Text('Jatuh Tempo: ${AppData.formatDate(loan.dueDate)}'),
              Text(
                'Status Perpanjangan: ${loan.isExtended ? "Sudah pernah diperpanjang (1/1)" : "Belum diperpanjang (0/1)"}',
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                icon: const Icon(Icons.update),
                label: const Text('Perpanjang 7 hari'),
                onPressed: () async {
                  Navigator.pop(sheetContext);
                  if (!mounted) return;

                  if (loan.isExtended) {
                    await Notifier.showAlert(
                      context,
                      'Peringatan Perpanjangan',
                      'Buku "${loan.book.title}" sudah pernah diperpanjang 1 kali dan tidak dapat diperpanjang lagi.',
                    );
                  } else {
                    setState(() {
                      loan.dueDate = loan.dueDate.add(const Duration(days: 7));
                      loan.isExtended = true;
                    });
                    Notifier.showSuccess(
                      context,
                      'Berhasil diperpanjang 7 hari hingga ${AppData.formatDate(loan.dueDate)}.',
                    );
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Loan> loans = AppData.activeLoans;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Riwayat Peminjaman'),
      ),
      body: loans.isEmpty
          ? const Center(
              child: Padding(
                padding: EdgeInsets.all(24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.inbox_rounded,
                      size: 72,
                      color: Colors.grey,
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Belum ada peminjaman aktif',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Silakan pilih buku dari katalog untuk mulai meminjam.',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: loans.length,
              itemBuilder: (context, index) {
                final Loan loan = loans[index];
                return Dismissible(
                  key: ValueKey(loan.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    margin: const EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                      color: Colors.red.shade600,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.assignment_return, color: Colors.white),
                        SizedBox(width: 8),
                        Text(
                          'Kembalikan',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  onDismissed: (_) => _returnBookWithUndo(index, loan),
                  child: Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      onTap: () => _showLoanDetailSheet(loan),
                      leading: CircleAvatar(
                        backgroundColor: loan.book.coverColor,
                        child: const Icon(Icons.book, color: Colors.white),
                      ),
                      title: Text(
                        loan.book.title,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        'Jatuh Tempo: ${AppData.formatDate(loan.dueDate)}'
                        '${loan.isExtended ? " (Diperpanjang)" : ""}',
                      ),
                      trailing: const Icon(Icons.chevron_right),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
