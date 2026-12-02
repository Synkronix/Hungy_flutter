import 'package:flutter/material.dart';
import '../models/book.dart';
import '../models/loan.dart';
import '../models/user.dart';
import '../utils/app_data.dart';
import '../utils/notifier.dart';

class LoanFormScreen extends StatefulWidget {
  final Book book;

  const LoanFormScreen({super.key, required this.book});

  @override
  State<LoanFormScreen> createState() => _LoanFormScreenState();
}

class _LoanFormScreenState extends State<LoanFormScreen> {
  DateTime? _startDate;
  int? _durationDays;
  bool _submitted = false;

  bool get _isPartiallyFilled =>
      !_submitted && (_startDate != null || _durationDays != null);

  Future<void> _pickStartDate() async {
    final DateTime now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _startDate ?? now,
      firstDate: now,
      lastDate: now.add(const Duration(days: 30)),
    );
    if (!mounted) return;
    if (picked != null) {
      setState(() {
        _startDate = picked;
      });
    }
  }

  Future<void> _pickDuration() async {
    final int? selected = await showModalBottomSheet<int>(
      context: context,
      builder: (BuildContext sheetContext) {
        const List<int> options = [3, 7, 14];
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  'Pilih Durasi Peminjaman',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
              const Divider(height: 1),
              ...options.map((days) {
                return ListTile(
                  leading: const Icon(Icons.timelapse),
                  title: Text('$days Hari'),
                  onTap: () => Navigator.pop(sheetContext, days),
                );
              }),
            ],
          ),
        );
      },
    );

    if (!mounted) return;
    if (selected != null) {
      setState(() {
        _durationDays = selected;
      });
    }
  }

  Future<void> _submitLoan() async {
    if (_startDate == null) {
      Notifier.showError(context, 'Silakan pilih tanggal mulai peminjaman!');
      return;
    }
    if (_durationDays == null) {
      Notifier.showError(context, 'Silakan pilih durasi peminjaman!');
      return;
    }

    final DateTime dueDate = _startDate!.add(Duration(days: _durationDays!));

    final bool confirmed = await Notifier.showConfirm(
      context,
      'Ringkasan Peminjaman',
      'Judul Buku: ${widget.book.title}\n'
          'Tanggal Mulai: ${AppData.formatDate(_startDate!)}\n'
          'Tanggal Jatuh Tempo: ${AppData.formatDate(dueDate)}',
      confirmText: 'Ajukan',
      cancelText: 'Batal',
    );

    if (!mounted) return;

    if (confirmed) {
      final User borrower = AppData.currentUser ??
          const User(
            nama: AppData.validUsername,
            nim: AppData.validPassword,
          );

      final Loan newLoan = Loan(
        id: 'LN-${DateTime.now().millisecondsSinceEpoch}',
        book: widget.book,
        borrower: borrower,
        startDate: _startDate!,
        dueDate: dueDate,
      );

      widget.book.isAvailable = false;
      AppData.activeLoans.add(newLoan);
      _submitted = true;

      Navigator.pop(context, newLoan);
    }
  }

  @override
  Widget build(BuildContext context) {
    final DateTime? previewDueDate = (_startDate != null && _durationDays != null)
        ? _startDate!.add(Duration(days: _durationDays!))
        : null;

    return PopScope(
      canPop: !_isPartiallyFilled,
      onPopInvokedWithResult: (bool didPop, Object? result) async {
        if (didPop) return;
        final bool discard = await Notifier.showConfirm(
          context,
          'Buang perubahan?',
          'Formulir peminjaman sudah diisi sebagian. Apakah Anda yakin ingin membuang perubahan?',
          confirmText: 'Buang',
          cancelText: 'Lanjut Isi',
        );
        if (discard && context.mounted) {
          Navigator.pop(context);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Form Peminjaman'),
        ),
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                child: ListTile(
                  leading: const Icon(Icons.book, color: Colors.indigo),
                  title: Text(
                    widget.book.title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(widget.book.author),
                ),
              ),
              const SizedBox(height: 20),
              ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                  side: BorderSide(color: Colors.grey.shade400),
                ),
                leading: const Icon(Icons.calendar_today),
                title: const Text('Tanggal Mulai'),
                subtitle: Text(
                  _startDate != null
                      ? AppData.formatDate(_startDate!)
                      : 'Belum dipilih',
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: _pickStartDate,
              ),
              const SizedBox(height: 16),
              ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                  side: BorderSide(color: Colors.grey.shade400),
                ),
                leading: const Icon(Icons.schedule),
                title: const Text('Durasi Peminjaman'),
                subtitle: Text(
                  _durationDays != null
                      ? '$_durationDays Hari'
                      : 'Belum dipilih (3, 7, atau 14 hari)',
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: _pickDuration,
              ),
              if (previewDueDate != null) ...[
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.indigo.withAlpha(25),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    'Estimasi Jatuh Tempo: ${AppData.formatDate(previewDueDate)}',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ],
              const Spacer(),
              FilledButton(
                onPressed: _submitLoan,
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text('Ajukan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
