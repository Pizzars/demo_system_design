import 'package:intl/intl.dart';

extension DateTimeExtension on DateTime {
  
  int daysCount() => DateTime(year, month + 1, 0).day;

  DateTime get startOfMonth {
    return DateTime(year, month);
  }

  DateTime get endOfMonth {
    return DateTime(year, month, daysCount());
  }

  DateTime get startOfDay {
    return DateTime(year, month, day);
  }

  DateTime get endOfDay {
    return DateTime(year, month, day, 23, 59, 59);
  }

  DateTime substractMonth() {
    DateTime prevMont = DateTime(year, month).subtract(
      const Duration(days: 1),
    );
    return DateTime(prevMont.year, prevMont.month, day);
  }

  DateTime addMonth() {
    DateTime prevMont = DateTime(year, month, daysCount()).add(
      const Duration(days: 1),
    );
    return DateTime(prevMont.year, prevMont.month, day);
  }
}

extension DateTimeExtensionNullable on DateTime? {
  String format({String? pattern = 'yMMMd'}) {
    if (this == null) {
      return '--';
    }
    return DateFormat(pattern).format(this!);
  }
}

int getMonthNumber(String monthName) {
  switch (monthName.toLowerCase()) {
    case 'january':
      return 1;
    case 'february':
      return 2;
    case 'march':
      return 3;
    case 'april':
      return 4;
    case 'may':
      return 5;
    case 'june':
      return 6;
    case 'july':
      return 7;
    case 'august':
      return 8;
    case 'september':
      return 9;
    case 'october':
      return 10;
    case 'november':
      return 11;
    case 'december':
      return 12;
    default:
      throw Exception('Invalid month name: $monthName');
  }
}

String getMonthByNumber(int month) {
  switch (month) {
    case 1:
      return 'January';
    case 2:
      return 'february';
    case 3:
      return 'March';
    case 4:
      return 'April';
    case 5:
      return 'May';
    case 6:
      return 'June';
    case 7:
      return 'July';
    case 8:
      return 'August';
    case 9:
      return 'September';
    case 10:
      return 'October';
    case 11:
      return 'November';
    case 12:
      return 'December';
    default:
      throw Exception('Invalid month number: $month');
  }
}
