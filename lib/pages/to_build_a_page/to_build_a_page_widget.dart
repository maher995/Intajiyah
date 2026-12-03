import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/schema/enums/enums.dart';
import '/components/progress_metric_widget.dart';
import '/components/task_item_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'to_build_a_page_model.dart';
export 'to_build_a_page_model.dart';

/// "I need to build a mobile app screen named TaskCompletionTracking for an
/// energy-based productivity app called 'Intajiyah'.
///
/// Please guide me step-by-step or set up the following requirements
/// precisely in FlutterFlow:
///
/// 1. Page & Backend Setup:
///
/// Collection: tasks (Firestore).
///
/// Required Authenticated User checks to prevent null values.
///
/// 2. On Page Load Actions:
///
/// Action 1 (Active Tasks): Query Collection tasks, Query Type: List of
/// Documents, Filter 1: user_id EQUALS Authenticated User > User ID, Filter
/// 2: status NOT EQUAL TO completed (combined with AND). Output variable
/// name: activeTasks.
///
/// Action 2 (Today's Completed Tasks): Query Collection tasks, Query Type:
/// List of Documents, Filter 1: user_id EQUALS Authenticated User > User ID,
/// Filter 2: completed_at EQUALS startOfDay() (combined with AND). Output
/// variable name: completedToday.
///
/// 3. UI Bindings & Calculations:
///
/// Active Tasks List: Bind the task list generator using activeTasks.
///
/// Remaining Tasks Text: Bind to activeTasks > List Length.
///
/// Daily Goal Progress & Progress Bar: Use an Inline Function (or custom
/// calculation) taking completedToday length divided by total tasks (e.g.,
/// using a page state or dynamic count) to accurately calculate percentage
/// values (e.g., completed / total) without any null reference errors."
class ToBuildAPageWidget extends StatefulWidget {
  const ToBuildAPageWidget({super.key});

  static String routeName = 'ToBuildAPage';
  static String routePath = '/toBuildAPage';

  @override
  State<ToBuildAPageWidget> createState() => _ToBuildAPageWidgetState();
}

class _ToBuildAPageWidgetState extends State<ToBuildAPageWidget> {
  late ToBuildAPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ToBuildAPageModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.activeTasks = await queryTasksRecordOnce(
        queryBuilder: (tasksRecord) => tasksRecord
            .where(
              'user_id',
              isEqualTo: currentUserUid,
            )
            .where(
              'status',
              isNotEqualTo: TaskStatus.completed.serialize(),
            ),
      );
      _model.completedToday = await queryTasksRecordOnce(
        queryBuilder: (tasksRecord) => tasksRecord
            .where(
              'user_id',
              isEqualTo: currentUserUid,
            )
            .where(
              'completed_at',
              isGreaterThanOrEqualTo: functions.startOfToday(),
            ),
      );
      safeSetState(() {});
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: SingleChildScrollView(
          primary: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).secondaryBackground,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(24.0),
                    bottomRight: Radius.circular(24.0),
                  ),
                  shape: BoxShape.rectangle,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: EdgeInsets.all(24.0),
                      child: Container(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Column(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () async {
                                        context
                                            .pushNamed(TasksWidget.routeName);
                                      },
                                      child: Icon(
                                        Icons.arrow_back,
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        size: 24.0,
                                      ),
                                    ),
                                    Text(
                                      'Intajiyah',
                                      style: FlutterFlowTheme.of(context)
                                          .labelLarge
                                          .override(
                                            font: GoogleFonts.inter(
                                              fontWeight: FontWeight.w800,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelLarge
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .primary,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w800,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelLarge
                                                    .fontStyle,
                                            lineHeight: 1.4,
                                          ),
                                    ),
                                    Text(
                                      'Task Tracking',
                                      style: FlutterFlowTheme.of(context)
                                          .headlineMedium
                                          .override(
                                            font: GoogleFonts.interTight(
                                              fontWeight: FontWeight.bold,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .headlineMedium
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.bold,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .headlineMedium
                                                    .fontStyle,
                                            lineHeight: 1.4,
                                          ),
                                    ),
                                  ].divide(SizedBox(height: 4.0)),
                                ),
                                Container(
                                  width: 40.0,
                                  height: 40.0,
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context).primary,
                                    shape: BoxShape.circle,
                                  ),
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: Text(
                                    'AR',
                                    textAlign: TextAlign.center,
                                    maxLines: 1,
                                    style: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelMedium
                                                    .fontStyle,
                                          ),
                                          color: Colors.white,
                                          fontSize: 15.2,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelMedium
                                                  .fontStyle,
                                          lineHeight: 1.4,
                                        ),
                                    overflow: TextOverflow.clip,
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: Color(0x0D4B39EF),
                                borderRadius: BorderRadius.circular(24.0),
                                shape: BoxShape.rectangle,
                                border: Border.all(
                                  color: Color(0x334B39EF),
                                  width: 1.0,
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(24.0),
                                child: Container(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Column(
                                            mainAxisSize: MainAxisSize.min,
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                'Daily Goal Progress',
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .override(
                                                          font: GoogleFonts
                                                              .interTight(
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleSmall
                                                                    .fontStyle,
                                                          ),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleSmall
                                                                  .fontStyle,
                                                        ),
                                              ),
                                              Text(
                                                '${valueOrDefault<String>(
                                                  _model.completedToday
                                                      ?.where(
                                                          (e) => !e.isDeleted)
                                                      .toList()
                                                      .length
                                                      .toString(),
                                                  '0',
                                                )} of ${valueOrDefault<String>(
                                                  (valueOrDefault<int>(
                                                            _model
                                                                .completedToday
                                                                ?.where((e) =>
                                                                    !e.isDeleted)
                                                                .toList()
                                                                .length,
                                                            0,
                                                          ) +
                                                          valueOrDefault<int>(
                                                            _model.activeTasks
                                                                ?.where((e) =>
                                                                    !e.isDeleted)
                                                                .toList()
                                                                .length,
                                                            0,
                                                          ))
                                                      .toString(),
                                                  '0',
                                                )} tasks completed today',
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .bodySmall
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .bodySmall
                                                                .fontStyle,
                                                      ),
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .secondaryText,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodySmall
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .bodySmall
                                                              .fontStyle,
                                                      lineHeight: 1.4,
                                                    ),
                                              ),
                                            ].divide(SizedBox(height: 4.0)),
                                          ),
                                          Text(
                                            '${valueOrDefault<String>(
                                              ((int var1, int var2) {
                                                return (var1 + var2) == 0
                                                    ? 0
                                                    : ((var1 / (var1 + var2)) *
                                                            100)
                                                        .round();
                                              }(
                                                  valueOrDefault<int>(
                                                    _model.completedToday
                                                        ?.where(
                                                            (e) => !e.isDeleted)
                                                        .toList()
                                                        .length,
                                                    0,
                                                  ),
                                                  valueOrDefault<int>(
                                                    _model.activeTasks
                                                        ?.where(
                                                            (e) => !e.isDeleted)
                                                        .toList()
                                                        .length,
                                                    0,
                                                  ))).toString(),
                                              '0',
                                            )}%',
                                            style: FlutterFlowTheme.of(context)
                                                .titleMedium
                                                .override(
                                                  font: GoogleFonts.interTight(
                                                    fontWeight: FontWeight.w900,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleMedium
                                                            .fontStyle,
                                                  ),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primary,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w900,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleMedium
                                                          .fontStyle,
                                                  lineHeight: 1.4,
                                                ),
                                          ),
                                        ],
                                      ),
                                      LinearPercentIndicator(
                                        percent: valueOrDefault<double>(
                                          (int var1, int var2) {
                                            return (var1 + var2) == 0
                                                ? 0.0
                                                : var1 / (var1 + var2);
                                          }(
                                              valueOrDefault<int>(
                                                _model.completedToday
                                                    ?.where((e) => !e.isDeleted)
                                                    .toList()
                                                    .length,
                                                0,
                                              ),
                                              valueOrDefault<int>(
                                                _model.activeTasks
                                                    ?.where((e) => !e.isDeleted)
                                                    .toList()
                                                    .length,
                                                0,
                                              )),
                                          0.0,
                                        ),
                                        lineHeight: 8.0,
                                        animation: true,
                                        animateFromLastPercent: true,
                                        progressColor:
                                            FlutterFlowTheme.of(context)
                                                .primary,
                                        backgroundColor:
                                            FlutterFlowTheme.of(context)
                                                .alternate,
                                        barRadius: Radius.circular(9999.0),
                                        padding: EdgeInsets.zero,
                                      ),
                                    ].divide(SizedBox(height: 16.0)),
                                  ),
                                ),
                              ),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: wrapWithModel(
                                    model: _model.progressMetricModel1,
                                    updateCallback: () => safeSetState(() {}),
                                    child: ProgressMetricWidget(
                                      icon: Icon(
                                        Icons.list_alt_rounded,
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        size: 16.0,
                                      ),
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      label: 'Remaining',
                                      value: valueOrDefault<String>(
                                        _model.activeTasks
                                            ?.where((e) => !e.isDeleted)
                                            .toList()
                                            .length
                                            .toString(),
                                        '0',
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 1,
                                  child: wrapWithModel(
                                    model: _model.progressMetricModel2,
                                    updateCallback: () => safeSetState(() {}),
                                    child: ProgressMetricWidget(
                                      icon: Icon(
                                        Icons.bolt_rounded,
                                        color: FlutterFlowTheme.of(context)
                                            .primaryText,
                                        size: 16.0,
                                      ),
                                      color:
                                          FlutterFlowTheme.of(context).tertiary,
                                      label: 'Energy Used',
                                      value: valueOrDefault<String>(
                                        (valueOrDefault<int>(
                                                  _model.completedToday
                                                      ?.where(
                                                          (e) => !e.isDeleted)
                                                      .toList()
                                                      .length,
                                                  0,
                                                ) *
                                                20)
                                            .toString(),
                                        '0',
                                      ),
                                    ),
                                  ),
                                ),
                              ].divide(SizedBox(width: 16.0)),
                            ),
                          ].divide(SizedBox(height: 24.0)),
                        ),
                      ),
                    ),
                    Container(
                      height: 1.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).alternate,
                        shape: BoxShape.rectangle,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.all(24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'Active Tasks',
                          style:
                              FlutterFlowTheme.of(context).titleMedium.override(
                                    font: GoogleFonts.interTight(
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontStyle,
                                    lineHeight: 1.4,
                                  ),
                        ),
                        Text(
                          '${valueOrDefault<String>(
                            _model.activeTasks
                                ?.where((e) => !e.isDeleted)
                                .toList()
                                .length
                                .toString(),
                            '0',
                          )} items remaining',
                          style: FlutterFlowTheme.of(context)
                              .labelMedium
                              .override(
                                font: GoogleFonts.inter(
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                ),
                                color:
                                    FlutterFlowTheme.of(context).secondaryText,
                                letterSpacing: 0.0,
                                fontWeight: FlutterFlowTheme.of(context)
                                    .labelMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .labelMedium
                                    .fontStyle,
                                lineHeight: 1.4,
                              ),
                        ),
                      ],
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Builder(
                          builder: (context) {
                            final taskItem = _model.activeTasks
                                    ?.where((e) => !e.isDeleted)
                                    .toList()
                                    .toList() ??
                                [];

                            return Column(
                              mainAxisSize: MainAxisSize.max,
                              children: List.generate(taskItem.length,
                                  (taskItemIndex) {
                                final taskItemItem = taskItem[taskItemIndex];
                                return TaskItemWidget(
                                  key: Key(
                                      'Key3jw_${taskItemIndex}_of_${taskItem.length}'),
                                  isUrgent: taskItemItem.priority ==
                                      TaskPriority.highFocus,
                                  title: taskItemItem.title,
                                  time: valueOrDefault<String>(
                                    dateTimeFormat("jm", taskItemItem.dueDate),
                                    '- - : - -',
                                  ),
                                  energy: taskItemItem.effortLevel?.name,
                                );
                              }),
                            );
                          },
                        ),
                      ].divide(SizedBox(height: 8.0)),
                    ),
                  ].divide(SizedBox(height: 16.0)),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 24.0, 0.0, 24.0),
                child: Container(
                  child: Container(
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(24.0, 0.0, 24.0, 0.0),
                      child: Container(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  'Completed Today',
                                  style: FlutterFlowTheme.of(context)
                                      .titleMedium
                                      .override(
                                        font: GoogleFonts.interTight(
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleMedium
                                                  .fontStyle,
                                        ),
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleMedium
                                            .fontStyle,
                                        lineHeight: 1.4,
                                      ),
                                ),
                              ],
                            ),
                            Builder(
                              builder: (context) {
                                final completedItem = _model.completedToday
                                        ?.where((e) => !e.isDeleted)
                                        .toList()
                                        .toList() ??
                                    [];

                                return Column(
                                  mainAxisSize: MainAxisSize.max,
                                  children: List.generate(completedItem.length,
                                      (completedItemIndex) {
                                    final completedItemItem =
                                        completedItem[completedItemIndex];
                                    return TaskItemWidget(
                                      key: Key(
                                          'Key3cd_${completedItemIndex}_of_${completedItem.length}'),
                                      isUrgent: completedItemItem.priority ==
                                          TaskPriority.highFocus,
                                      title: completedItemItem.title,
                                      time:
                                          completedItemItem.dueDate?.toString(),
                                      energy:
                                          completedItemItem.effortLevel?.name,
                                    );
                                  }),
                                );
                              },
                            ),
                          ].divide(SizedBox(height: 16.0)),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).primaryBackground,
                  shape: BoxShape.rectangle,
                ),
                child: Padding(
                  padding: EdgeInsets.all(24.0),
                  child: Container(
                    child: Container(
                      width: 0.0,
                      height: 0.0,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
