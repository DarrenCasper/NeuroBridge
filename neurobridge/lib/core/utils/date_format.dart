import 'package:intl/intl.dart';

/// Shared `intl` formatters under the `id_ID` locale. Call
/// `initializeDateFormatting('id_ID')` once at startup before using these.
abstract final class AppDateFormat {
  static final DateFormat dayAbbrev = DateFormat('EEE', 'id_ID');
  static final DateFormat dayNumber = DateFormat('d', 'id_ID');
  static final DateFormat time = DateFormat('HH.mm', 'id_ID');
  static final DateFormat fullDate = DateFormat('EEEE, d MMMM yyyy', 'id_ID');
  static final DateFormat dateAndTime = DateFormat(
    'd MMM yyyy · HH.mm',
    'id_ID',
  );
}
