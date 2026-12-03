import '/backend/backend.dart';
import '/components/stat_card_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'analytics_statics_widget.dart' show AnalyticsStaticsWidget;
import 'package:flutter/material.dart';

class AnalyticsStaticsModel extends FlutterFlowModel<AnalyticsStaticsWidget> {
  ///  Local state fields for this page.

  List<EnergyLogsRecord> lastWeekEnergyLogs = [];
  void addToLastWeekEnergyLogs(EnergyLogsRecord item) =>
      lastWeekEnergyLogs.add(item);
  void removeFromLastWeekEnergyLogs(EnergyLogsRecord item) =>
      lastWeekEnergyLogs.remove(item);
  void removeAtIndexFromLastWeekEnergyLogs(int index) =>
      lastWeekEnergyLogs.removeAt(index);
  void insertAtIndexInLastWeekEnergyLogs(int index, EnergyLogsRecord item) =>
      lastWeekEnergyLogs.insert(index, item);
  void updateLastWeekEnergyLogsAtIndex(
          int index, Function(EnergyLogsRecord) updateFn) =>
      lastWeekEnergyLogs[index] = updateFn(lastWeekEnergyLogs[index]);

  String weeklyInsight = 'Analyzing your weekly productivity...';

  bool isGeneratingWeeklyInsight = false;

  List<TasksRecord> lastWeekTasks = [];
  void addToLastWeekTasks(TasksRecord item) => lastWeekTasks.add(item);
  void removeFromLastWeekTasks(TasksRecord item) => lastWeekTasks.remove(item);
  void removeAtIndexFromLastWeekTasks(int index) =>
      lastWeekTasks.removeAt(index);
  void insertAtIndexInLastWeekTasks(int index, TasksRecord item) =>
      lastWeekTasks.insert(index, item);
  void updateLastWeekTasksAtIndex(int index, Function(TasksRecord) updateFn) =>
      lastWeekTasks[index] = updateFn(lastWeekTasks[index]);

  List<HabitsRecord> lastWeekHabits = [];
  void addToLastWeekHabits(HabitsRecord item) => lastWeekHabits.add(item);
  void removeFromLastWeekHabits(HabitsRecord item) =>
      lastWeekHabits.remove(item);
  void removeAtIndexFromLastWeekHabits(int index) =>
      lastWeekHabits.removeAt(index);
  void insertAtIndexInLastWeekHabits(int index, HabitsRecord item) =>
      lastWeekHabits.insert(index, item);
  void updateLastWeekHabitsAtIndex(
          int index, Function(HabitsRecord) updateFn) =>
      lastWeekHabits[index] = updateFn(lastWeekHabits[index]);

  List<MoodLogsRecord> lastWeekMoodLogs = [];
  void addToLastWeekMoodLogs(MoodLogsRecord item) => lastWeekMoodLogs.add(item);
  void removeFromLastWeekMoodLogs(MoodLogsRecord item) =>
      lastWeekMoodLogs.remove(item);
  void removeAtIndexFromLastWeekMoodLogs(int index) =>
      lastWeekMoodLogs.removeAt(index);
  void insertAtIndexInLastWeekMoodLogs(int index, MoodLogsRecord item) =>
      lastWeekMoodLogs.insert(index, item);
  void updateLastWeekMoodLogsAtIndex(
          int index, Function(MoodLogsRecord) updateFn) =>
      lastWeekMoodLogs[index] = updateFn(lastWeekMoodLogs[index]);

  double weeklyFocusHours = 0.0;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in AnalyticsStatics widget.
  List<EnergyLogsRecord>? lastWeekEnergyResult;
  // Stores action output result for [Firestore Query - Query a collection] action in AnalyticsStatics widget.
  List<FocusSessionsRecord>? weeklyFocusSessions;
  // Stores action output result for [Custom Action - generateWeeklyInsight] action in AnalyticsStatics widget.
  String? weeklyInsightResult;
  // Model for StatCard.
  late StatCardModel statCardModel1;
  // Model for StatCard.
  late StatCardModel statCardModel2;
  // Model for StatCard.
  late StatCardModel statCardModel3;
  // Model for StatCard.
  late StatCardModel statCardModel4;
  // Model for StatCard.
  late StatCardModel statCardModel5;

  @override
  void initState(BuildContext context) {
    statCardModel1 = createModel(context, () => StatCardModel());
    statCardModel2 = createModel(context, () => StatCardModel());
    statCardModel3 = createModel(context, () => StatCardModel());
    statCardModel4 = createModel(context, () => StatCardModel());
    statCardModel5 = createModel(context, () => StatCardModel());
  }

  @override
  void dispose() {
    statCardModel1.dispose();
    statCardModel2.dispose();
    statCardModel3.dispose();
    statCardModel4.dispose();
    statCardModel5.dispose();
  }
}
