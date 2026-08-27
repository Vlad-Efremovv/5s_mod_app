import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lean_production/ui/common/style/size_text.dart';
import 'package:lean_production/ui/common/style/title_text.dart';
import 'package:table_calendar/table_calendar.dart';

import '../values/colors.dart';
import 'card.dart';

class CustomCalendar extends StatefulWidget {
  final Function(DateTime selectedDay) onSelectedDay;
  final Function(DateTime selectedDay) onPageChanged;

  final DateTime? startDay;
  final DateTime? lastDay;

  final bool? weekNumbersVisible;
  final List<DateTime>? markersDays;
  final CalendarFormat? calendarFormat;

  const CustomCalendar({
    super.key,
    this.startDay,
    this.lastDay,
    required this.onSelectedDay,
    required this.onPageChanged,
    this.weekNumbersVisible,
    this.markersDays,
    this.calendarFormat,
  });

  @override
  State<CustomCalendar> createState() => _CustomCalendarState();
}

class _CustomCalendarState extends State<CustomCalendar> {
  DateTime selectedDay = DateTime.now();

  @override
  void initState() {
    super.initState();
  }

  String capitalize(String s) =>
      s.isNotEmpty ? s[0].toUpperCase() + s.substring(1) : '';

  bool isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CustomCard(
        widths: double.infinity,
        child: TableCalendar(
          selectedDayPredicate: (day) => isSameDay(selectedDay, day),
          focusedDay: selectedDay,
          firstDay: widget.startDay ?? DateTime(2024, 1, 1),
          lastDay:
              widget.lastDay ?? DateTime.now().add(const Duration(hours: 3)),
          rowHeight: 50,
          calendarBuilders: CalendarBuilders(
            headerTitleBuilder: (context, day) {
              return Center(
                child: TitleText(
                  size: 18,
                  text: capitalize(
                    DateFormat('LLLL, yyyy', 'ru_RU').format(day),
                  ),
                ),
              );
            },
            dowBuilder: (context, day) {
              return Center(
                  child: TitleText(
                text: capitalize(DateFormat.E("ru_RU").format(day)),
                size: 14,
              ));
            },
            markerBuilder: (context, date, events) {
              final List<Widget> markers = [];
              if (widget.markersDays != null &&
                  widget.markersDays!
                      .any((markerDate) => isSameDay(markerDate, date))) {
                markers.add(
                  Padding(
                    padding: const EdgeInsets.only(bottom: 5),
                    child: Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.mainKsc,
                      ),
                    ),
                  ),
                );
              }

              return Stack(children: markers);
            },
          ),
          headerStyle: HeaderStyle(
            leftChevronIcon: Icon(Icons.arrow_circle_left_outlined,
                color: AppColors.fieldText.withOpacity(.7)),
            rightChevronIcon: Icon(Icons.arrow_circle_right_outlined,
                color: AppColors.fieldText.withOpacity(.7)),
            formatButtonVisible: false,
          ),
          startingDayOfWeek: StartingDayOfWeek.monday,
          onDaySelected: (newSelectedDay, focusedDay) {
            selectedDay = newSelectedDay;
            widget.onSelectedDay(selectedDay);
            setState(() {});
          },
          onPageChanged: (DateTime newSelectedDay) {
            selectedDay = newSelectedDay;
            widget.onPageChanged(newSelectedDay);
            setState(() {});
          },
          calendarStyle: CalendarStyle(
            defaultTextStyle: TextStyle(
              color: AppColors.txtMain,
              fontSize: getTextSize(16),
              fontWeight: FontWeight.w400,
            ),
            weekendTextStyle: TextStyle(
              color: AppColors.statesTxtError,
              fontSize: getTextSize(16),
              fontWeight: FontWeight.w400,
            ),
            selectedTextStyle: TextStyle(
              color: AppColors.white,
              fontSize: getTextSize(16),
              fontWeight: FontWeight.w500,
            ),
            todayTextStyle: TextStyle(
              color: AppColors.txtMain,
              fontSize: getTextSize(16),
              fontWeight: FontWeight.w400,
            ),
            selectedDecoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.mainKsc,
            ),
            todayDecoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.white,
            ),
            outsideDaysVisible: true,
            markerDecoration: const BoxDecoration(
              color: AppColors.blueOK,
              shape: BoxShape.circle,
            ),
            markerSize: 5,
          ),
          weekNumbersVisible: widget.weekNumbersVisible ?? false,
          locale: "ru_RU",
          calendarFormat: widget.calendarFormat ?? CalendarFormat.month,
        ),
      ),
    );
  }
}
