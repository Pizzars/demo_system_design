import 'package:flutter/material.dart';
import 'package:verse_ds/design/atoms/atoms.dart';
import 'package:verse_ds/design/tokens/tokens.dart';
import 'package:verse_ds/extensions/date_time_extension.dart';
import 'package:verse_ds/extensions/dimens_extension.dart';
import 'package:table_calendar/table_calendar.dart';

final kToday = DateTime.now();
final kFirstDay = DateTime(kToday.year, kToday.month - 3, kToday.day);
final kLastDay = DateTime(kToday.year, kToday.month + 3, kToday.day);

class CustomDatePicker extends StatefulWidget {
  const CustomDatePicker({super.key});

  @override
  State<CustomDatePicker> createState() => _CustomDatePickerState();
}

class _CustomDatePickerState extends State<CustomDatePicker> {
  final CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: context.all(spacing3),
      decoration: Decorators.containerDecorator(),
      child: TableCalendar(
        firstDay: kFirstDay,
        lastDay: kLastDay,
        focusedDay: _focusedDay,
        calendarFormat: _calendarFormat,
        selectedDayPredicate: _onSelectedDayPredicate,
        onDaySelected: onDaySelected,
        rowHeight: 56,
        daysOfWeekStyle: DaysOfWeekStyle(
          weekdayStyle: Styles.text(
            fontWeight: FontWeight.w600,
          ),
          weekendStyle: Styles.text(
            fontWeight: FontWeight.w600,
          ),
        ),
        headerStyle: HeaderStyle(
            leftChevronIcon: const Icon(Icons.arrow_left),
            rightChevronIcon: const Icon(Icons.arrow_right),
            formatButtonVisible: false,
            titleCentered: true,
            titleTextFormatter: (date, locale) =>
                date.format(pattern: 'MMMM y'),
            titleTextStyle: Styles.text(
              fontWeight: FontWeight.w700,
            )),
        calendarBuilders: CalendarBuilders(
          todayBuilder: (context, day, focusedDay) {
            return Container(
                decoration: const BoxDecoration(
                    color: Palette.whiteAlpha900,
                    borderRadius: BorderRadius.all(Radius.circular(3))),
                child: Center(
                  child: FText(day.format(pattern: 'd')),
                ));
          },
          defaultBuilder: (context, day, focusedDay) {
            return Container(
                decoration: const BoxDecoration(
                    color: Palette.whiteAlpha900,
                    borderRadius: BorderRadius.all(Radius.circular(3))),
                child: Center(
                  child: FText(day.format(pattern: 'd')),
                ));
          },
          selectedBuilder: (context, day, focusedDay) {
            return Container(
                decoration: const BoxDecoration(
                    color: Palette.primary,
                    borderRadius: BorderRadius.all(Radius.circular(8))),
                child: Center(
                  child: FText(
                    day.format(pattern: 'd'),
                    textColor: Palette.whiteAlpha900,
                    fontWeight: FontWeight.w600,
                  ),
                ));
          },
        ),
      ),
    );
  }

  bool _onSelectedDayPredicate(DateTime day) {
    return isSameDay(_selectedDay, day);
  }

  void onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    if (!isSameDay(_selectedDay, selectedDay)) {
      setState(() {
        _selectedDay = selectedDay;
        _focusedDay = focusedDay;
      });
    }
  }
}
