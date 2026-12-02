import 'book.dart';
import 'user.dart';

class Loan {
  final String id;
  final Book book;
  final User borrower;
  final DateTime startDate;
  DateTime dueDate;
  bool isExtended;

  Loan({
    required this.id,
    required this.book,
    required this.borrower,
    required this.startDate,
    required this.dueDate,
    this.isExtended = false,
  });
}
