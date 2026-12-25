import 'package:flutter/material.dart';

import '../config.dart';

/// Home: shows the reading log.
/// TODO(P1) AppBar title contains studentId · empty-state text when the list is empty
/// TODO(P3) each row is a Row (not ListTile): CircleAvatar(pages) · title · status icon
///          counter "อ่านจบ m/n เล่ม" · a very long title must not overflow
/// TODO(P4) FAB opens AddScreen and waits for the Book it pops
/// TODO(P5) tapping a row opens DetailScreen(book: ...) and waits for true
/// TODO(P6) decide where the list lives
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('บันทึกการอ่าน · $studentId')),
      body: const Center(child: Text('TODO: Home')),
    );
  }
}
