import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_w6_reading_log/config.dart';
import 'package:quiz_w6_reading_log/main.dart';
import 'package:quiz_w6_reading_log/validators.dart';

void main() {
  test('config calculates personal limits for 67113282', () {
    expect(studentId, '67113282');
    expect(minTitle, 5);
    expect(maxPages, 600);
  });

  test('validators enforce minTitle after trim and 1..maxPages', () {
    expect(validateTitle(''), isNotNull);
    expect(validateTitle('   '), isNotNull);
    expect(validateTitle('abcd'), 'ชื่อต้องยาวอย่างน้อย 5 ตัวอักษร');
    expect(validateTitle('  abcd  '), 'ชื่อต้องยาวอย่างน้อย 5 ตัวอักษร');
    expect(validateTitle('  abcde  '), isNull);
    expect(validateTitle('Clean Code'), isNull);

    expect(validatePages(''), isNotNull);
    expect(validatePages('abc'), isNotNull);
    expect(validatePages('12.5'), isNotNull);
    expect(validatePages('0'), 'จำนวนหน้าต้องอยู่ระหว่าง 1–600');
    expect(validatePages('601'), 'จำนวนหน้าต้องอยู่ระหว่าง 1–600');
    expect(validatePages('1'), isNull);
    expect(validatePages('600'), isNull);
    expect(validatePages(' 250 '), isNull);
  });

  testWidgets('Full P1–P6 flow works without ListTile or overflow', (t) async {
    await t.pumpWidget(const ReadingLogApp());

    // P1: AppBar shows studentId, counter 0/0, empty message
    expect(find.textContaining('67113282'), findsOneWidget);
    expect(find.text('อ่านจบ 0/0 เล่ม'), findsOneWidget);
    expect(find.text('ยังไม่มีหนังสือ กด + เพื่อเพิ่ม'), findsOneWidget);

    // P4: Open Add and press Back -> nothing added
    await t.tap(find.byType(FloatingActionButton));
    await t.pumpAndSettle();
    expect(find.text('เพิ่มหนังสือ'), findsOneWidget);
    await t.pageBack();
    await t.pumpAndSettle();
    expect(find.text('อ่านจบ 0/0 เล่ม'), findsOneWidget);

    // P2: Validation errors on both fields
    await t.tap(find.byType(FloatingActionButton));
    await t.pumpAndSettle();
    await t.enterText(find.byType(TextFormField).at(0), 'abcd');
    await t.enterText(find.byType(TextFormField).at(1), '650');
    await t.tap(find.text('บันทึก'));
    await t.pumpAndSettle();
    expect(find.text('ชื่อต้องยาวอย่างน้อย 5 ตัวอักษร'), findsOneWidget);
    expect(find.text('จำนวนหน้าต้องอยู่ระหว่าง 1–600'), findsOneWidget);

    // P4: Add valid book with surrounding spaces
    await t.enterText(find.byType(TextFormField).at(0), '  Clean Code  ');
    await t.enterText(find.byType(TextFormField).at(1), '240');
    await t.tap(find.text('บันทึก'));
    await t.pumpAndSettle();
    expect(find.text('Clean Code'), findsOneWidget);
    expect(find.text('240'), findsOneWidget);
    expect(find.text('อ่านจบ 0/1 เล่ม'), findsOneWidget);
    expect(find.byType(ListTile), findsNothing);

    // P3: Add very long title (>= 60 chars) without overflow
    const longTitle =
        'ประวัติศาสตร์การพัฒนาแอปพลิเคชันบนอุปกรณ์เคลื่อนที่ตั้งแต่ยุคแรกจนถึงปัจจุบัน';
    await t.tap(find.byType(FloatingActionButton));
    await t.pumpAndSettle();
    await t.enterText(find.byType(TextFormField).at(0), longTitle);
    await t.enterText(find.byType(TextFormField).at(1), '185');
    await t.tap(find.text('บันทึก'));
    await t.pumpAndSettle();
    expect(find.text(longTitle), findsOneWidget);
    expect(find.text('อ่านจบ 0/2 เล่ม'), findsOneWidget);
    expect(t.takeException(), isNull);

    // P5: Open detail and mark finished
    await t.tap(find.text('Clean Code'));
    await t.pumpAndSettle();
    expect(find.text('รายละเอียด'), findsOneWidget);
    await t.tap(find.text('อ่านจบแล้ว'));
    await t.pumpAndSettle();

    expect(find.text('อ่านจบ 1/2 เล่ม'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
    expect(find.byIcon(Icons.menu_book), findsOneWidget);
    final cleanCodeText = t.widget<Text>(find.text('Clean Code'));
    expect(cleanCodeText.style?.decoration, TextDecoration.lineThrough);
  });
}
