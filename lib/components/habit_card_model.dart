import '/flutter_flow/flutter_flow_util.dart';
import 'habit_card_widget.dart' show HabitCardWidget;
import 'package:flutter/material.dart';

class HabitCardModel extends FlutterFlowModel<HabitCardWidget> {
  ///  Local state fields for this component.

  bool? completedLocally = false;

  bool? completionOverrideSet = false;

  bool? completionUpdating = false;

  bool? todayDone = false;

  List<String> completedDays = [];
  void addToCompletedDays(String item) => completedDays.add(item);
  void removeFromCompletedDays(String item) => completedDays.remove(item);
  void removeAtIndexFromCompletedDays(int index) =>
      completedDays.removeAt(index);
  void insertAtIndexInCompletedDays(int index, String item) =>
      completedDays.insert(index, item);
  void updateCompletedDaysAtIndex(int index, Function(String) updateFn) =>
      completedDays[index] = updateFn(completedDays[index]);

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Custom Action - getWeekCompletedDays] action in HabitCard widget.
  List<String>? weekCompletedDays;
  // Stores action output result for [Custom Action - toggleHabitCompletion] action in IconButton widget.
  String? completionResult;
  // Stores action output result for [Custom Action - getWeekCompletedDays] action in IconButton widget.
  List<String>? weekCompletedDays2;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
