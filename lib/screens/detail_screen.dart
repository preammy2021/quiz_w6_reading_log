import 'package:flutter/material.dart';

import '../models/book.dart';

/// Screen displaying the details of a single book with an action to mark it finished.
class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('รายละเอียด')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(book.title, style: textTheme.headlineSmall),
            const SizedBox(height: 12),
            Text('จำนวนหน้า: ${book.pages} หน้า', style: textTheme.bodyLarge),
            const SizedBox(height: 8),
            Text(
              book.finished ? 'สถานะ: อ่านจบแล้ว' : 'สถานะ: ยังอ่านไม่จบ',
              style: textTheme.bodyLarge,
            ),
            const SizedBox(height: 28),
            FilledButton(
              onPressed: book.finished
                  ? null
                  : () => Navigator.pop(context, true),
              child: const Text('อ่านจบแล้ว'),
            ),
          ],
        ),
      ),
    );
  }
}
