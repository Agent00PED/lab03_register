// Lab L3 · validators. Pure Dart: each function returns an error message,
// or null when the value is valid (null is the Form's signal for "OK").
// Check in order: empty → type → range. Every function starts with trim().

// AC1: empty → 'Required' · longer than 50 → 'Max 50 characters'
String? validateName(String? value) {
  final text = value?.trim() ?? '';
  if (text.isEmpty) return 'Required';
  if (text.length > 50) return 'Max 50 characters';
  return null;
}

final _digits = RegExp(r'^\d+$');

// AC1, AC3: empty → 'Required' · not only digits → 'Digits only'
// · length not 7–10 → 'Must be 7–10 digits'
String? validateStudentId(String? value) {
  final text = value?.trim() ?? '';
  if (text.isEmpty) return 'Required';
  if (!_digits.hasMatch(text)) return 'Digits only';
  if (text.length < 7 || text.length > 10) return 'Must be 7–10 digits';
  return null;
}

final _email = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

// AC1, AC4: empty → 'Required' · not text@text.text → 'Invalid email'
String? validateEmail(String? value) {
  final text = value?.trim() ?? '';
  if (text.isEmpty) return 'Required';
  if (!_email.hasMatch(text)) return 'Invalid email';
  return null;
}

// AC1, AC5: empty → 'Required' · not a whole number → 'Numbers only'
// · outside 1–8 → 'Must be 1–8'
String? validateYear(String? value) {
  final text = value?.trim() ?? '';
  if (text.isEmpty) return 'Required';
  final year = int.tryParse(text);
  if (year == null) return 'Numbers only';
  if (year < 1 || year > 8) return 'Must be 1–8';
  return null;
}
