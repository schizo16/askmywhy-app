import 'package:intl/intl.dart';

class AppDateUtils {
  static final DateFormat _ymd = DateFormat('yyyy-MM-dd');
  static final DateFormat _displayDate = DateFormat('EEEE, dd/MM/yyyy', 'vi');
  static final DateFormat _displayTime = DateFormat('HH:mm');
  static final DateFormat _displayShort = DateFormat('dd/MM');
  static final DateFormat _displayMonth = DateFormat('MM/yyyy');
  static final DateFormat _iso8601 = DateFormat("yyyy-MM-dd'T'HH:mm:ss'Z'");

  static String toYmd(DateTime date) => _ymd.format(date);
  static String toDisplayDate(DateTime date) => _displayDate.format(date);
  static String toDisplayTime(DateTime date) => _displayTime.format(date);
  static String toDisplayShort(DateTime date) => _displayShort.format(date);
  static String toDisplayMonth(DateTime date) => _displayMonth.format(date);
  static String toIso8601(DateTime date) => _iso8601.format(date);

  static DateTime parseYmd(String ymd) => _ymd.parse(ymd);

  static String timeAgo(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);
    if (diff.inDays > 0) return '${diff.inDays} ngày trước';
    if (diff.inHours > 0) return '${diff.inHours} giờ trước';
    if (diff.inMinutes > 0) return '${diff.inMinutes} phút trước';
    return 'Vừa xong';
  }

  static String greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Chào buổi sáng';
    if (hour < 18) return 'Chào buổi chiều';
    return 'Chào buổi tối';
  }
}
