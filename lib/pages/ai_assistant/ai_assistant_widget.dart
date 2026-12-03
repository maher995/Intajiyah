import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:flutter/material.dart';
import 'ai_assistant_model.dart';
export 'ai_assistant_model.dart';

/// DSL page AiAssistant
class AiAssistantWidget extends StatefulWidget {
  const AiAssistantWidget({
    super.key,
    this.initialMessage,
  });

  final String? initialMessage;

  static String routeName = 'AiAssistant';
  static String routePath = '/aiAssistant';

  @override
  State<AiAssistantWidget> createState() => _AiAssistantWidgetState();
}

class _AiAssistantWidgetState extends State<AiAssistantWidget> {
  late AiAssistantModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AiAssistantModel());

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
        body: SafeArea(
          top: true,
          child: Container(
            width: double.infinity,
            height: double.infinity,
            child: custom_widgets.AIAssistantChat(
              width: double.infinity,
              height: double.infinity,
              initialMessage: widget.initialMessage,
            ),
          ),
        ),
      ),
    );
  }
}
