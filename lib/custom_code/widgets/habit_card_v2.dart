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

class HabitCardV2 extends StatefulWidget {
  const HabitCardV2({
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
  final DocumentReference habitRef;
  final String title;
  final String? emoji;
  final List<String>? selectedDays;
  final Future Function()? onLongPress;

  @override
  State<HabitCardV2> createState() => _HabitCardV2State();
}

class _HabitCardV2State extends State<HabitCardV2> {
  bool _overrideSet = false;
  bool _local = false;
  bool _updating = false;

  static const List<String> _weekOrder = [
    'Sun',
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat'
  ];
  static const List<String> _dartDayNames = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun'
  ];

  String _dayKey(DateTime d) => '${d.year}-${d.month}-${d.day}';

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
    final today = DateTime(now.year, now.month, now.day);
    final todayName = _dartDayNames[today.weekday - 1];
    final isTodayScheduled = selectedDays.contains(todayName);
    final weekStart =
        DateTime(today.year, today.month, today.day - (today.weekday % 7));

    return StreamBuilder<List<HabitLogsRecord>>(
      stream: queryHabitLogsRecord(
        parent: widget.habitRef,
        queryBuilder: (q) => q
            .where('user_id', isEqualTo: currentUserUid)
            .where('log_date', isGreaterThanOrEqualTo: weekStart),
      ),
      builder: (context, weekSnapshot) {
        if (!weekSnapshot.hasData) {
          return SizedBox(height: 90);
        }
        final doneKeys = <String>{};
        for (final log in weekSnapshot.data!) {
          final d = log.logDate;
          if (log.completed == true && d != null) {
            doneKeys.add(_dayKey(d));
          }
        }
        final todayKey = _dayKey(today);
        final displayedCompleted =
            _overrideSet ? _local : doneKeys.contains(todayKey);

        final chips = <Widget>[];
        for (var i = 0; i < 7; i++) {
          final day = _weekOrder[i];
          final date =
              DateTime(weekStart.year, weekStart.month, weekStart.day + i);
          final key = _dayKey(date);
          final scheduled = selectedDays.contains(day);
          final done =
              key == todayKey ? displayedCompleted : doneKeys.contains(key);
          if (!scheduled && !done) continue;
          chips.add(_dayChip(context, day, done));
        }

        return Opacity(
          opacity: !isTodayScheduled ? 0.62 : (displayedCompleted ? 0.82 : 1.0),
          child: InkWell(
            splashColor: Colors.transparent,
            focusColor: Colors.transparent,
            hoverColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onLongPress: () async {
              if (widget.onLongPress != null) {
                await widget.onLongPress!();
              }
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
                      if (!isTodayScheduled && !displayedCompleted) {
                        ScaffoldMessenger.of(context).hideCurrentSnackBar();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('This habit isn\'t available today.'),
                            duration: Duration(seconds: 2),
                          ),
                        );
                        return;
                      }
                      if (_updating) return;
                      setState(() {
                        _updating = true;
                        _local = !displayedCompleted;
                        _overrideSet = true;
                      });

                      final result = await actions.toggleHabitCompletion(
                        widget.habitRef.id,
                        currentUserUid,
                        DateTime.now(),
                      );

                      if (result == '' || result.startsWith('milestone:')) {
                        await Future.delayed(const Duration(milliseconds: 750));
                      }
                      if (!mounted) return;
                      setState(() {
                        _overrideSet = false;
                        _local = false;
                        _updating = false;
                      });

                      if (result.startsWith('milestone:')) {
                        final n = result.substring('milestone:'.length);
                        await showDialog(
                          context: context,
                          builder: (dialogContext) => AlertDialog(
                            title: Text('🏆 $n-Day Streak!'),
                            content: Text('You reached a new habit milestone.'),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(dialogContext),
                                child: Text('Nice!'),
                              ),
                            ],
                          ),
                        );
                      } else if (result == 'not_scheduled') {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('This habit isn\'t available today.'),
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
                        color: displayedCompleted
                            ? theme.primary
                            : theme.secondaryBackground,
                        border: Border.all(
                          color: displayedCompleted
                              ? theme.primary
                              : theme.secondaryText,
                          width: 2,
                        ),
                      ),
                      child: Icon(
                        Icons.check_rounded,
                        size: 16,
                        color: displayedCompleted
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
                              (widget.emoji == null || widget.emoji!.isEmpty)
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
                                      (!isTodayScheduled || displayedCompleted)
                                          ? theme.secondaryText
                                          : theme.primaryText,
                                  letterSpacing: 0.0,
                                  decoration: displayedCompleted
                                      ? TextDecoration.lineThrough
                                      : TextDecoration.none,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 4),
                        StreamBuilder<List<StreaksRecord>>(
                          stream: queryStreaksRecord(
                            queryBuilder: (q) => q
                                .where('user_id', isEqualTo: currentUserUid)
                                .where('habit_ref', isEqualTo: widget.habitRef),
                            singleRecord: true,
                          ),
                          builder: (context, streakSnapshot) {
                            if (!streakSnapshot.hasData) {
                              return SizedBox(height: 20);
                            }
                            final list = streakSnapshot.data!;
                            final count = list.isNotEmpty
                                ? (list.first.currentCount ?? 0)
                                : 0;
                            return Row(
                              children: [
                                Text('🔥', style: TextStyle(fontSize: 12)),
                                SizedBox(width: 4),
                                Text(
                                  count == 0
                                      ? 'No streak yet'
                                      : '$count ${count == 1 ? 'Day' : 'Days'} Streak',
                                  style: theme.labelLarge.copyWith(
                                    color: (count == 0 || displayedCompleted)
                                        ? theme.secondaryText
                                        : theme.primaryText,
                                    letterSpacing: 0.0,
                                    decoration: displayedCompleted
                                        ? TextDecoration.lineThrough
                                        : TextDecoration.none,
                                  ),
                                ),
                              ],
                            );
                          },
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
  }
}
