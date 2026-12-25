import 'package:flutter/material.dart';

/// Detail: shows one book.
/// TODO(P5) receive the Book in the constructor · button "อ่านจบแล้ว" reports back to Home
class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('รายละเอียด')),
      body: const Center(child: Text('TODO: Detail')),
    );
  }
}
