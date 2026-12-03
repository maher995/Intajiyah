import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/instant_timer.dart';
import 'focus_session_widget.dart' show FocusSessionWidget;
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

class FocusSessionModel extends FlutterFlowModel<FocusSessionWidget> {
  ///  Local state fields for this page.

  int? remainingSeconds;

  bool isRunning = false;

  int? secondsLeft = 1500;

  bool isBreak = false;

  ///  State fields for stateful widgets in this page.

  InstantTimer? focusTick;
  AudioPlayer? soundPlayer;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    focusTick?.cancel();
  }
}
