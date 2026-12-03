import '/backend/backend.dart';
import '/components/progress_metric_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'to_build_a_page_widget.dart' show ToBuildAPageWidget;
import 'package:flutter/material.dart';

class ToBuildAPageModel extends FlutterFlowModel<ToBuildAPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in ToBuildAPage widget.
  List<TasksRecord>? activeTasks;
  // Stores action output result for [Firestore Query - Query a collection] action in ToBuildAPage widget.
  List<TasksRecord>? completedToday;
  // Model for ProgressMetric.
  late ProgressMetricModel progressMetricModel1;
  // Model for ProgressMetric.
  late ProgressMetricModel progressMetricModel2;

  @override
  void initState(BuildContext context) {
    progressMetricModel1 = createModel(context, () => ProgressMetricModel());
    progressMetricModel2 = createModel(context, () => ProgressMetricModel());
  }

  @override
  void dispose() {
    progressMetricModel1.dispose();
    progressMetricModel2.dispose();
  }
}
