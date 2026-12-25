import 'config.dart';

/// Validates book title: required and at least [minTitle] characters after trim.
/// Returns an error message, or null when the value is valid.
String? validateTitle(String? v) {
  final trimmed = (v ?? '').trim();
  if (trimmed.isEmpty) {
    return 'กรุณากรอกชื่อหนังสือ';
  }
  if (trimmed.length < minTitle) {
    return 'ชื่อต้องยาวอย่างน้อย $minTitle ตัวอักษร';
  }
  return null;
}

/// Validates page count: a whole number from 1 to [maxPages].
String? validatePages(String? v) {
  final trimmed = (v ?? '').trim();
  if (trimmed.isEmpty) {
    return 'กรุณากรอกจำนวนหน้า';
  }
  final parsed = int.tryParse(trimmed);
  if (parsed == null) {
    return 'จำนวนหน้าต้องเป็นจำนวนเต็ม';
  }
  if (parsed < 1 || parsed > maxPages) {
    return 'จำนวนหน้าต้องอยู่ระหว่าง 1–$maxPages';
  }
  return null;
}

String limitsText() => 'ชื่อ ≥ $minTitle ตัวอักษร · 1–$maxPages หน้า';
