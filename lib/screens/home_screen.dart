import 'package:flutter/material.dart';

import '../config.dart';
import '../models/book.dart';
import 'add_screen.dart';
import 'detail_screen.dart';

/// Home screen showing the reading log and progress counter.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Book> _books = [];

  int get _finishedCount => _books.where((book) => book.finished).length;

  Future<void> _openAddScreen() async {
    final addedBook = await Navigator.push<Book>(
      context,
      MaterialPageRoute(builder: (_) => const AddScreen()),
    );
    if (!mounted || addedBook == null) return;
    setState(() {
      _books.add(addedBook);
    });
  }

  Future<void> _openDetailScreen(Book book) async {
    final isDone = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => DetailScreen(book: book)),
    );
    if (!mounted || isDone != true) return;
    setState(() {
      book.finished = true;
    });
  }

  Widget _buildBookRow(Book book) {
    return InkWell(
      onTap: () => _openDetailScreen(book),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          children: [
            CircleAvatar(
              radius: 22,
              child: Text('${book.pages}'),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                book.title,
                style: TextStyle(
                  fontSize: 16,
                  decoration: book.finished ? TextDecoration.lineThrough : null,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Icon(book.finished ? Icons.check_circle : Icons.menu_book),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('บันทึกการอ่าน · $studentId')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(
              'อ่านจบ $_finishedCount/${_books.length} เล่ม',
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: _books.isEmpty
                ? const Center(
                    child: Text('ยังไม่มีหนังสือ กด + เพื่อเพิ่ม'),
                  )
                : ListView.builder(
                    itemCount: _books.length,
                    itemBuilder: (_, index) => _buildBookRow(_books[index]),
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddScreen,
        child: const Icon(Icons.add),
      ),
    );
  }
}
