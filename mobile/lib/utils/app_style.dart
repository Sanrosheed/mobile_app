import 'package:flutter/material.dart';

const Color primaryColor = Color(0xFF1E3A8A); // brand primary (navy)
const Color primaryLight = Color(0xFFE9EEF5); // brand primary light
const Color secondaryColor = Color(0xFFEC9114); // brand secondary (orange)
const Color customBlue = Color(0xFF0ACCFF);
const Color customRed = Color(0xFFD8587E);
const Color sidebarText = Color(0xFF2A3547);
const Color textGrey = Color(0xFF7C8FAC);
const Color textDark = Color(0xFF1C2536);

const Color bgColor = primaryLight;

final List<BoxShadow> softShadow = [
  BoxShadow(
    color: Colors.black.withValues(alpha: 0.06),
    blurRadius: 16,
    offset: const Offset(0, 6),
  ),
];

// each category gets its own colour
Color categoryColor(String category) {
  switch (category.toLowerCase().trim()) {
    case 'flutter':
      return customBlue;
    case 'laravel':
      return customRed;
    case 'api':
      return secondaryColor;
  }

  const others = [primaryColor, secondaryColor, customBlue, customRed];
  int total = 0;
  for (final c in category.codeUnits) {
    total += c;
  }
  return others[total % others.length];
}

IconData categoryIcon(String category) {
  switch (category.toLowerCase().trim()) {
    case 'flutter':
      return Icons.phone_android_rounded;
    case 'laravel':
      return Icons.code_rounded;
    case 'api':
      return Icons.cloud_outlined;
  }
  return Icons.menu_book_rounded;
}

// turns 2026-10-19T10:00:00.000000Z into "19 Oct 2026"
String formatDate(String raw) {
  final date = DateTime.tryParse(raw);
  if (date == null) return 'Unknown';

  const months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
  ];
  final local = date.toLocal();
  return '${local.day} ${months[local.month - 1]} ${local.year}';
}


InputDecoration appInput({
  String? label,
  String? hint,
  IconData? icon,
  bool alignTop = false,
}) {
  OutlineInputBorder border(Color color, [double width = 1]) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  return InputDecoration(
    labelText: label,
    hintText: hint,
    prefixIcon: icon == null ? null : Icon(icon, color: textGrey),
    alignLabelWithHint: alignTop,
    filled: true,
    fillColor: Colors.white,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    border: border(const Color(0xFFE5E7EB)),
    enabledBorder: border(const Color(0xFFE5E7EB)),
    focusedBorder: border(primaryColor, 1.8),
    errorBorder: border(customRed),
    focusedErrorBorder: border(customRed, 1.8),
  );
}