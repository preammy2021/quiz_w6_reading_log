import 'package:flutter/material.dart';

import '../models/book.dart';
import '../validators.dart';

/// Screen for adding a new book using a validated Form.
class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _pagesController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _pagesController.dispose();
    super.dispose();
  }

  void _saveBook() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }
    final title = _titleController.text.trim();
    final pages = int.parse(_pagesController.text.trim());
    Navigator.pop(context, Book(title, pages));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เพิ่มหนังสือ')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: 'ชื่อหนังสือ'),
                validator: validateTitle,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _pagesController,
                decoration: const InputDecoration(labelText: 'จำนวนหน้า'),
                keyboardType: TextInputType.number,
                validator: validatePages,
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _saveBook(),
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: _saveBook,
                child: const Text('บันทึก'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
