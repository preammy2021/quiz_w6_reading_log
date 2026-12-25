import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_w6_reading_log/config.dart';
import 'package:quiz_w6_reading_log/main.dart';

void main() {
  testWidgets('AppBar shows the student ID', (t) async {
    await t.pumpWidget(const ReadingLogApp());
    expect(find.textContaining(studentId), findsOneWidget);
  });
}
