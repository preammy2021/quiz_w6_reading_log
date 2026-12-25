import 'package:flutter/material.dart';

/// Add: a Form with two fields (title, pages) that use lib/validators.dart.
/// TODO(P2) show the error under each field; Save only when the form is valid
/// TODO(P4) Save pops a Book back to Home
/// TODO(P6) release what you create in this State
class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เพิ่มหนังสือ')),
      body: const Center(child: Text('TODO: Add')),
    );
  }
}
