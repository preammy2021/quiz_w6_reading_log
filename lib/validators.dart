import 'config.dart';

/// TODO(P2): title is required and at least [minTitle] characters after trim.
/// Return an error message, or null when the value is valid.
String? validateTitle(String? v) {
  return null;
}

/// TODO(P2): pages is a whole number from 1 to [maxPages].
String? validatePages(String? v) {
  return null;
}

// Used so the import is not reported as unused before you write the code.
String limitsText() => 'ชื่อ ≥ $minTitle ตัวอักษร · 1–$maxPages หน้า';
