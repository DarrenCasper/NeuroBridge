/// The segmented filter on Jurnal Harian: Hari ini · Minggu ini · Bulan ini.
enum JournalRange {
  today(label: 'Hari ini'),
  thisWeek(label: 'Minggu ini'),
  thisMonth(label: 'Bulan ini')
  ;

  const JournalRange({required this.label});

  final String label;

  /// Whether [timestamp] falls within this range, evaluated against [now].
  /// Week starts Monday, matching the Beranda week ribbon.
  bool includes(DateTime timestamp, DateTime now) {
    final today = DateTime(now.year, now.month, now.day);
    final day = DateTime(timestamp.year, timestamp.month, timestamp.day);

    switch (this) {
      case JournalRange.today:
        return day == today;
      case JournalRange.thisWeek:
        final monday = today.subtract(Duration(days: today.weekday - 1));
        final sunday = monday.add(const Duration(days: 6));
        return !day.isBefore(monday) && !day.isAfter(sunday);
      case JournalRange.thisMonth:
        return timestamp.year == now.year && timestamp.month == now.month;
    }
  }
}
