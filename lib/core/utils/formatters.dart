const List<String> _monthsShort = <String>[
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

const List<String> _weekdaysShort = <String>[
  'Mon',
  'Tue',
  'Wed',
  'Thu',
  'Fri',
  'Sat',
  'Sun',
];

/// Formats an integer with Indian digit grouping, e.g. 1234567 -> 12,34,567.
String formatIndianNumber(num value) {
  final String digits = value.round().abs().toString();
  if (digits.length <= 3) return digits;
  final String lastThree = digits.substring(digits.length - 3);
  final String rest = digits.substring(0, digits.length - 3);
  final StringBuffer grouped = StringBuffer();
  for (int i = 0; i < rest.length; i++) {
    if (i > 0 && (rest.length - i) % 2 == 0) grouped.write(',');
    grouped.write(rest[i]);
  }
  return '${grouped.toString()},$lastThree';
}

String formatRupees(num value) => '₹${formatIndianNumber(value)}';

String formatCompactRupees(num value) {
  if (value >= 10000000) {
    return '₹${(value / 10000000).toStringAsFixed(2)}Cr';
  }
  if (value >= 100000) {
    return '₹${(value / 100000).toStringAsFixed(1)}L';
  }
  if (value >= 1000) {
    return '₹${(value / 1000).toStringAsFixed(value >= 10000 ? 0 : 1)}k';
  }
  return '₹${value.round()}';
}

String formatDate(DateTime date) =>
    '${date.day} ${_monthsShort[date.month - 1]} ${date.year}';

String formatDateShort(DateTime date) =>
    '${date.day} ${_monthsShort[date.month - 1]}';

String formatWeekday(DateTime date) => _weekdaysShort[date.weekday - 1];

String formatDateTime(DateTime date) =>
    '${formatDateShort(date)}, ${formatTime(date)}';

String formatTime(DateTime date) {
  final int hour = date.hour % 12 == 0 ? 12 : date.hour % 12;
  final String minute = date.minute.toString().padLeft(2, '0');
  final String suffix = date.hour >= 12 ? 'PM' : 'AM';
  return '$hour:$minute $suffix';
}

String formatDuration(int minutes) {
  if (minutes < 60) return '$minutes min';
  final int hours = minutes ~/ 60;
  final int remaining = minutes % 60;
  if (remaining == 0) return '${hours}h';
  return '${hours}h ${remaining}m';
}

String exactKg(double kg) => kg.toString().replaceFirst(RegExp(r'\.0$'), '');

String formatWeight(double kg) {
  if (kg >= 1000) {
    final double tonnes = kg / 1000;
    return '${tonnes.toStringAsFixed(tonnes >= 10 ? 1 : 2)} t';
  }
  return '${kg.round()} kg';
}

String formatVolume(double cubicMetres) =>
    '${cubicMetres.toStringAsFixed(cubicMetres >= 10 ? 0 : 1)} m³';

String relativeTime(DateTime time) {
  final Duration diff = DateTime.now().difference(time);
  if (diff.inMinutes < 1) return 'Just now';
  if (diff.inMinutes < 60) return '${diff.inMinutes} min ago';
  if (diff.inHours < 24) return '${diff.inHours} hr ago';
  if (diff.inDays == 1) return 'Yesterday';
  if (diff.inDays < 7) return '${diff.inDays} days ago';
  return formatDateShort(time);
}

String greetingFor(DateTime time) {
  if (time.hour < 12) return 'Good morning';
  if (time.hour < 17) return 'Good afternoon';
  return 'Good evening';
}

String initialsOf(String name) {
  final List<String> parts = name
      .trim()
      .split(RegExp(r'\s+'))
      .where((String part) => part.isNotEmpty)
      .toList();
  if (parts.isEmpty) return 'RS';
  if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
  return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
}

String todayLabel(DateTime date) {
  final DateTime now = DateTime.now();
  final DateTime today = DateTime(now.year, now.month, now.day);
  final DateTime target = DateTime(date.year, date.month, date.day);
  final int difference = target.difference(today).inDays;
  if (difference == 0) return 'Today';
  if (difference == 1) return 'Tomorrow';
  if (difference == -1) return 'Yesterday';
  return formatDateShort(date);
}

String percentage(num value) => '${value.round()}%';
