// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import '/auth/firebase_auth/auth_util.dart';
import '/custom_code/actions/index.dart' as actions;
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

class HabitCardV3 extends StatefulWidget {
  const HabitCardV3({
    super.key,
    this.width,
    this.height,
    required this.habitRef,
    required this.title,
    this.emoji,
    this.selectedDays,
    this.onLongPress,
  });

  final double? width;
  final double? height;
  final dynamic habitRef;
  final String title;
  final String? emoji;
  final List<String>? selectedDays;
  final dynamic onLongPress;

  @override
  State<HabitCardV3> createState() => _HabitCardV3State();
}

class _HabitCardV3State extends State<HabitCardV3> {
  bool _updating = false;
  int _refreshVersion = 0;

  static const List<String> _weekOrder = [
    'Sun',
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
  ];
  static const List<String> _dartDayNames = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];

  DateTime _dateOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  bool _sameDate(DateTime first, DateTime second) {
    final a = _dateOnly(first);
    final b = _dateOnly(second);
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  Widget _dayChip(BuildContext context, String day, bool done) {
    final theme = FlutterFlowTheme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: done ? theme.primary : theme.secondaryBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: done ? theme.primary : theme.alternate,
          width: 1,
        ),
      ),
      padding: EdgeInsets.fromLTRB(8, 3, 8, 3),
      child: Text(
        done ? '✓ $day' : day,
        style: theme.labelSmall.copyWith(
          color: done ? theme.info : theme.secondaryText,
          letterSpacing: 0.0,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    final selectedDays = widget.selectedDays ?? const <String>[];
    final now = DateTime.now();
    final today = _dateOnly(now);
    final todayName = _dartDayNames[today.weekday - 1];
    final isTodayScheduled = selectedDays.contains(todayName);
    final weekStart =
        DateTime(today.year, today.month, today.day - today.weekday % 7);
    final weekEnd = weekStart.add(const Duration(days: 7));

    return StreamBuilder<List<HabitLogsRecord>>(
      key: ValueKey(_refreshVersion),
      stream: queryHabitLogsRecord(
        parent: widget.habitRef,
        queryBuilder: (q) => q
            .where('user_id', isEqualTo: currentUserUid)
            .where('log_date', isGreaterThanOrEqualTo: weekStart)
            .where('log_date', isLessThan: weekEnd),
      ),
      builder: (context, logSnapshot) {
        if (!logSnapshot.hasData) return SizedBox(height: 90);

        // Weekly chips are generated from calendar dates in this Sunday-to-Saturday
        // window, and are completed only by a true HabitLogs record for that date.
        final completedDates = <DateTime>[];
        for (final log in logSnapshot.data!) {
          final logDate = log.logDate;
          if (log.completed == true && logDate != null) {
            completedDates.add(_dateOnly(logDate));
          }
        }

        // Today's checkbox is derived only from today's own completed HabitLogs record.
        final completedToday =
            completedDates.any((date) => _sameDate(date, today));

        final chips = <Widget>[];
        for (var i = 0; i < 7; i++) {
          final day = _weekOrder[i];
          final date = weekStart.add(Duration(days: i));
          final scheduled = selectedDays.contains(day);
          final completedOnDate =
              completedDates.any((loggedDate) => _sameDate(loggedDate, date));
          if (!scheduled && !completedOnDate) continue;
          chips.add(_dayChip(context, day, completedOnDate));
        }

        return StreamBuilder<List<StreaksRecord>>(
          key: ValueKey('streak-$_refreshVersion'),
          stream: queryStreaksRecord(
            queryBuilder: (q) => q
                .where('user_id', isEqualTo: currentUserUid)
                .where('habit_ref', isEqualTo: widget.habitRef),
            singleRecord: true,
          ),
          builder: (context, streakSnapshot) {
            final streakRecords =
                streakSnapshot.data ?? const <StreaksRecord>[];
            // The streak label is loaded only from StreaksRecord.currentCount.
            // Chip history and today's checkbox never determine or style it.
            final count = streakRecords.isNotEmpty
                ? (streakRecords.first.currentCount ?? 0)
                : 0;

            return Opacity(
              opacity: !isTodayScheduled ? 0.62 : (completedToday ? 0.82 : 1.0),
              child: InkWell(
                splashColor: Colors.transparent,
                focusColor: Colors.transparent,
                hoverColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onLongPress: () async {
                  await widget.onLongPress?.call();
                },
                child: Container(
                  width: widget.width,
                  decoration: BoxDecoration(
                    color: theme.secondaryBackground,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: theme.alternate, width: 1),
                  ),
                  padding: EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GestureDetector(
                        onTap: () async {
                          if (!isTodayScheduled && !completedToday) {
                            ScaffoldMessenger.of(context)
                              ..hideCurrentSnackBar()
                              ..showSnackBar(
                                SnackBar(
                                  content: Text(
                                      'This habit isn\'t available today.'),
                                  duration: Duration(seconds: 2),
                                ),
                              );
                            return;
                          }
                          if (_updating) return;
                          setState(() => _updating = true);

                          final result = await actions.toggleHabitCompletion(
                            widget.habitRef.id,
                            currentUserUid,
                            DateTime.now(),
                          );

                          if (!mounted) return;
                          if (result == '' || result.startsWith('milestone:')) {
                            // Read committed server data before rebuilding both streams.
                            await FirebaseFirestore.instance
                                .collection('habits')
                                .doc(widget.habitRef.id)
                                .collection('habit_logs')
                                .get(const GetOptions(source: Source.server));
                            await FirebaseFirestore.instance
                                .collection('streaks')
                                .doc(widget.habitRef.id)
                                .get(const GetOptions(source: Source.server));
                          }
                          if (!mounted) return;
                          setState(() {
                            _updating = false;
                            _refreshVersion++;
                          });

                          if (result.startsWith('milestone:')) {
                            final n = result.substring('milestone:'.length);
                            await showDialog(
                              context: context,
                              builder: (dialogContext) => AlertDialog(
                                title: Text('🏆 $n-Day Streak!'),
                                content:
                                    Text('You reached a new habit milestone.'),
                                actions: [
                                  TextButton(
                                    onPressed: () =>
                                        Navigator.pop(dialogContext),
                                    child: Text('Nice!'),
                                  ),
                                ],
                              ),
                            );
                          } else if (result == 'not_scheduled') {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content:
                                    Text('This habit isn\'t available today.'),
                                duration: Duration(seconds: 2),
                              ),
                            );
                          } else if (result != '') {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                    'Couldn\'t update the habit. Please try again.'),
                                duration: Duration(seconds: 3),
                              ),
                            );
                          }
                        },
                        child: Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: completedToday
                                ? theme.primary
                                : theme.secondaryBackground,
                            border: Border.all(
                              color: completedToday
                                  ? theme.primary
                                  : theme.secondaryText,
                              width: 2,
                            ),
                          ),
                          child: Icon(
                            Icons.check_rounded,
                            size: 16,
                            color: completedToday
                                ? Colors.white
                                : Colors.transparent,
                          ),
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              children: [
                                Text(
                                  (widget.emoji == null ||
                                          widget.emoji!.isEmpty)
                                      ? '💪'
                                      : widget.emoji!,
                                  style: TextStyle(fontSize: 18),
                                ),
                                SizedBox(width: 4),
                                Flexible(
                                  child: Text(
                                    widget.title,
                                    style: theme.titleMedium.copyWith(
                                      color:
                                          (!isTodayScheduled || completedToday)
                                              ? theme.secondaryText
                                              : theme.primaryText,
                                      letterSpacing: 0.0,
                                      decoration: completedToday
                                          ? TextDecoration.lineThrough
                                          : TextDecoration.none,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 4),
                            Row(
                              children: [
                                Text('🔥', style: TextStyle(fontSize: 12)),
                                SizedBox(width: 4),
                                Text(
                                  count == 0
                                      ? 'No streak yet'
                                      : '$count ${count == 1 ? 'Day' : 'Days'} Streak',
                                  style: theme.labelLarge.copyWith(
                                    color: count == 0
                                        ? theme.secondaryText
                                        : theme.primaryText,
                                    letterSpacing: 0.0,
                                    decoration: TextDecoration.none,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 4),
                            Wrap(
                              spacing: 6,
                              runSpacing: 6,
                              alignment: WrapAlignment.start,
                              children: chips,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
