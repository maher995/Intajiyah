import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/custom_cloud_functions/custom_cloud_function_response_manager.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:async';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'add_task_sheet_model.dart';
export 'add_task_sheet_model.dart';

class AddTaskSheetWidget extends StatefulWidget {
  const AddTaskSheetWidget({
    super.key,
    this.initialTaskText,
    this.taskRecord,
  });

  final String? initialTaskText;
  final TasksRecord? taskRecord;

  @override
  State<AddTaskSheetWidget> createState() => _AddTaskSheetWidgetState();
}

class _AddTaskSheetWidgetState extends State<AddTaskSheetWidget> {
  late AddTaskSheetModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AddTaskSheetModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      if (widget.taskRecord != null) {
        _model.loadedVersion = _model.createdTask?.version;
        safeSetState(() {});
      }
    });

    _model.titleFieldTextController ??=
        TextEditingController(text: widget.initialTaskText);
    _model.titleFieldFocusNode ??= FocusNode();
    _model.titleFieldFocusNode!.addListener(
      () async {
        if (_model.titleFieldTextController.text != '') {
          try {
            final result = await FirebaseFunctions.instance
                .httpsCallable('categorizeTask')
                .call({
              "taskTitle": _model.titleFieldTextController.text,
            });
            _model.categorizeResult = CategorizeTaskCloudFunctionCallResponse(
              data: result.data,
              succeeded: true,
              resultAsString: result.data.toString(),
              jsonBody: result.data,
            );
          } on FirebaseFunctionsException catch (error) {
            _model.categorizeResult = CategorizeTaskCloudFunctionCallResponse(
              errorCode: error.code,
              succeeded: false,
            );
          }

          if (_model.categorizeResult?.succeeded == true) {
            safeSetState(() {
              _model.priorityValueController?.value = getJsonField(
                _model.categorizeResult!.jsonBody,
                r'''$.priority''',
              ).toString();
              _model.priorityValue = getJsonField(
                _model.categorizeResult!.jsonBody,
                r'''$.priority''',
              ).toString();
            });
            safeSetState(() {
              _model.effortLevelValueController?.value = getJsonField(
                _model.categorizeResult!.jsonBody,
                r'''$.effort_level''',
              ).toString();
              _model.effortLevelValue = getJsonField(
                _model.categorizeResult!.jsonBody,
                r'''$.effort_level''',
              ).toString();
            });
            safeSetState(() {
              _model.categoryValueController?.value = getJsonField(
                _model.categorizeResult!.jsonBody,
                r'''$.category''',
              ).toString();
              _model.categoryValue = getJsonField(
                _model.categorizeResult!.jsonBody,
                r'''$.category''',
              ).toString();
            });
          }
        }

        safeSetState(() {});
      },
    );
    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(20.0, 20.0, 20.0, 20.0),
          child: Container(
            width: 400.0,
            height: 346.18,
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).primaryBackground,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20.0),
                topRight: Radius.circular(20.0),
                bottomLeft: Radius.circular(20.0),
                bottomRight: Radius.circular(20.0),
              ),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsetsDirectional.fromSTEB(55.0, 25.0, 16.0, 16.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
              crossAxisAlignment: (FFCrossAxisAlignment.center).flutterValue,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 12.0),
                  child: Container(
                    width: MediaQuery.sizeOf(context).width * 0.7,
                    child: TextFormField(
                      controller: _model.titleFieldTextController,
                      focusNode: _model.titleFieldFocusNode,
                      onFieldSubmitted: (_) async {
                        if (_model.titleFieldTextController.text != '') {
                          try {
                            final result = await FirebaseFunctions.instance
                                .httpsCallable('categorizeTask')
                                .call({
                              "taskTitle": _model.titleFieldTextController.text,
                            });
                            _model.categorizeResultCopy =
                                CategorizeTaskCloudFunctionCallResponse(
                              data: result.data,
                              succeeded: true,
                              resultAsString: result.data.toString(),
                              jsonBody: result.data,
                            );
                          } on FirebaseFunctionsException catch (error) {
                            _model.categorizeResultCopy =
                                CategorizeTaskCloudFunctionCallResponse(
                              errorCode: error.code,
                              succeeded: false,
                            );
                          }

                          if (_model.categorizeResultCopy?.succeeded == true) {
                            safeSetState(() {
                              _model.priorityValueController?.value =
                                  getJsonField(
                                _model.categorizeResultCopy!.jsonBody,
                                r'''$.priority''',
                              ).toString();
                              _model.priorityValue = getJsonField(
                                _model.categorizeResultCopy!.jsonBody,
                                r'''$.priority''',
                              ).toString();
                            });
                            safeSetState(() {
                              _model.effortLevelValueController?.value =
                                  getJsonField(
                                _model.categorizeResultCopy!.jsonBody,
                                r'''$.effort_level''',
                              ).toString();
                              _model.effortLevelValue = getJsonField(
                                _model.categorizeResultCopy!.jsonBody,
                                r'''$.effort_level''',
                              ).toString();
                            });
                            safeSetState(() {
                              _model.categoryValueController?.value =
                                  getJsonField(
                                _model.categorizeResultCopy!.jsonBody,
                                r'''$.category''',
                              ).toString();
                              _model.categoryValue = getJsonField(
                                _model.categorizeResultCopy!.jsonBody,
                                r'''$.category''',
                              ).toString();
                            });
                          }
                        }

                        safeSetState(() {});
                      },
                      autofocus: false,
                      enabled: true,
                      obscureText: false,
                      decoration: InputDecoration(
                        isDense: true,
                        labelStyle:
                            FlutterFlowTheme.of(context).labelMedium.override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                ),
                        hintText: 'Task title',
                        hintStyle:
                            FlutterFlowTheme.of(context).labelMedium.override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                  ),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .labelMedium
                                      .fontStyle,
                                ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0x00000000),
                            width: 1.0,
                          ),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Color(0x00000000),
                            width: 1.0,
                          ),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: FlutterFlowTheme.of(context).error,
                            width: 1.0,
                          ),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: FlutterFlowTheme.of(context).error,
                            width: 1.0,
                          ),
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        filled: true,
                        fillColor:
                            FlutterFlowTheme.of(context).secondaryBackground,
                      ),
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.inter(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                      maxLength: 30,
                      maxLengthEnforcement: MaxLengthEnforcement.enforced,
                      cursorColor: FlutterFlowTheme.of(context).primaryText,
                      enableInteractiveSelection: true,
                      validator: _model.titleFieldTextControllerValidator
                          .asValidator(context),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 12.0),
                  child: FlutterFlowDropDown<String>(
                    controller: _model.priorityValueController ??=
                        FormFieldController<String>(
                      _model.priorityValue ??= '',
                    ),
                    options: List<String>.from(
                        TaskPriority.values.map((e) => e.name).toList()),
                    optionLabels: functions.priorityLabels(),
                    onChanged: (val) =>
                        safeSetState(() => _model.priorityValue = val),
                    width: MediaQuery.sizeOf(context).width * 0.7,
                    height: 40.0,
                    textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.inter(
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                    hintText: 'Select...',
                    icon: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: FlutterFlowTheme.of(context).secondaryText,
                      size: 24.0,
                    ),
                    fillColor: FlutterFlowTheme.of(context).secondaryBackground,
                    elevation: 2.0,
                    borderColor: Colors.transparent,
                    borderWidth: 0.0,
                    borderRadius: 8.0,
                    margin:
                        EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
                    hidesUnderline: true,
                    isOverButton: false,
                    isSearchable: false,
                    isMultiSelect: false,
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 12.0),
                  child: FlutterFlowDropDown<String>(
                    controller: _model.effortLevelValueController ??=
                        FormFieldController<String>(
                      _model.effortLevelValue ??= '',
                    ),
                    options: List<String>.from(
                        EffortLevel.values.map((e) => e.name).toList()),
                    optionLabels: functions.effortLabels(),
                    onChanged: (val) =>
                        safeSetState(() => _model.effortLevelValue = val),
                    width: MediaQuery.sizeOf(context).width * 0.7,
                    height: 40.0,
                    textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.inter(
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                    hintText: 'Select...',
                    icon: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: FlutterFlowTheme.of(context).secondaryText,
                      size: 24.0,
                    ),
                    fillColor: FlutterFlowTheme.of(context).secondaryBackground,
                    elevation: 2.0,
                    borderColor: Colors.transparent,
                    borderWidth: 0.0,
                    borderRadius: 8.0,
                    margin:
                        EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
                    hidesUnderline: true,
                    isOverButton: false,
                    isSearchable: false,
                    isMultiSelect: false,
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 12.0),
                  child: FlutterFlowDropDown<String>(
                    controller: _model.categoryValueController ??=
                        FormFieldController<String>(
                      _model.categoryValue ??= '',
                    ),
                    options: List<String>.from(
                        TaskCategory.values.map((e) => e.name).toList()),
                    optionLabels: functions.categoryLabels(),
                    onChanged: (val) =>
                        safeSetState(() => _model.categoryValue = val),
                    width: MediaQuery.sizeOf(context).width * 0.7,
                    height: 40.0,
                    textStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.inter(
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                    hintText: 'Select...',
                    icon: Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: FlutterFlowTheme.of(context).secondaryText,
                      size: 24.0,
                    ),
                    fillColor: FlutterFlowTheme.of(context).secondaryBackground,
                    elevation: 2.0,
                    borderColor: Colors.transparent,
                    borderWidth: 0.0,
                    borderRadius: 8.0,
                    margin:
                        EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
                    hidesUnderline: true,
                    isOverButton: false,
                    isSearchable: false,
                    isMultiSelect: false,
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 12.0),
                  child: FFButtonWidget(
                    onPressed: () async {
                      final _datePickedDate = await showDatePicker(
                        context: context,
                        initialDate: getCurrentTimestamp,
                        firstDate: getCurrentTimestamp,
                        lastDate: DateTime(2050),
                        builder: (context, child) {
                          return wrapInMaterialDatePickerTheme(
                            context,
                            child!,
                            headerBackgroundColor:
                                FlutterFlowTheme.of(context).primary,
                            headerForegroundColor:
                                FlutterFlowTheme.of(context).info,
                            headerTextStyle: FlutterFlowTheme.of(context)
                                .headlineLarge
                                .override(
                                  font: GoogleFonts.interTight(
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .headlineLarge
                                        .fontStyle,
                                  ),
                                  fontSize: 32.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .headlineLarge
                                      .fontStyle,
                                ),
                            pickerBackgroundColor: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            pickerForegroundColor:
                                FlutterFlowTheme.of(context).primaryText,
                            selectedDateTimeBackgroundColor:
                                FlutterFlowTheme.of(context).primary,
                            selectedDateTimeForegroundColor:
                                FlutterFlowTheme.of(context).info,
                            actionButtonForegroundColor:
                                FlutterFlowTheme.of(context).primaryText,
                            iconSize: 24.0,
                          );
                        },
                      );

                      TimeOfDay? _datePickedTime;
                      if (_datePickedDate != null) {
                        _datePickedTime = await showTimePicker(
                          context: context,
                          initialTime:
                              TimeOfDay.fromDateTime(getCurrentTimestamp),
                          builder: (context, child) {
                            return wrapInMaterialTimePickerTheme(
                              context,
                              child!,
                              headerBackgroundColor:
                                  FlutterFlowTheme.of(context).primary,
                              headerForegroundColor:
                                  FlutterFlowTheme.of(context).info,
                              headerTextStyle: FlutterFlowTheme.of(context)
                                  .headlineLarge
                                  .override(
                                    font: GoogleFonts.interTight(
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .headlineLarge
                                          .fontStyle,
                                    ),
                                    fontSize: 32.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .headlineLarge
                                        .fontStyle,
                                  ),
                              pickerBackgroundColor:
                                  FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                              pickerForegroundColor:
                                  FlutterFlowTheme.of(context).primaryText,
                              selectedDateTimeBackgroundColor:
                                  FlutterFlowTheme.of(context).primary,
                              selectedDateTimeForegroundColor:
                                  FlutterFlowTheme.of(context).info,
                              actionButtonForegroundColor:
                                  FlutterFlowTheme.of(context).primaryText,
                              iconSize: 24.0,
                            );
                          },
                        );
                      }

                      if (_datePickedDate != null && _datePickedTime != null) {
                        safeSetState(() {
                          _model.datePicked = DateTime(
                            _datePickedDate.year,
                            _datePickedDate.month,
                            _datePickedDate.day,
                            _datePickedTime!.hour,
                            _datePickedTime.minute,
                          );
                        });
                      } else if (_model.datePicked != null) {
                        safeSetState(() {
                          _model.datePicked = getCurrentTimestamp;
                        });
                      }
                      _model.dueDate = _model.datePicked;
                      safeSetState(() {});
                    },
                    text: _model.dueDate != null
                        ? dateTimeFormat("MMM d, y • h:mm a", _model.dueDate)
                        : 'Select due date',
                    options: FFButtonOptions(
                      width: MediaQuery.sizeOf(context).width * 0.7,
                      height: 40.0,
                      padding:
                          EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                      iconPadding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                      color: FlutterFlowTheme.of(context).primary,
                      textStyle:
                          FlutterFlowTheme.of(context).titleSmall.override(
                                font: GoogleFonts.interTight(
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                                color: Colors.white,
                                letterSpacing: 0.0,
                                fontWeight: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .fontStyle,
                              ),
                      elevation: 0.0,
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                ),
                if (!(widget.taskRecord != null))
                  FFButtonWidget(
                    onPressed: () async {
                      if (functions
                          .isNotBlank(_model.titleFieldTextController.text)!) {
                        try {
                          final result = await FirebaseFunctions.instance
                              .httpsCallable('categorizeTask')
                              .call({
                            "taskTitle": _model.titleFieldTextController.text,
                          });
                          _model.aiResult =
                              CategorizeTaskCloudFunctionCallResponse(
                            data: result.data,
                            succeeded: true,
                            resultAsString: result.data.toString(),
                            jsonBody: result.data,
                          );
                        } on FirebaseFunctionsException catch (error) {
                          _model.aiResult =
                              CategorizeTaskCloudFunctionCallResponse(
                            errorCode: error.code,
                            succeeded: false,
                          );
                        }

                        var tasksRecordReference = TasksRecord.collection.doc();
                        await tasksRecordReference.set(createTasksRecordData(
                          userId: currentUserUid,
                          title: _model.titleFieldTextController.text,
                          dueDate: _model.dueDate != null
                              ? _model.dueDate
                              : functions.startOfToday(),
                          effortLevel:
                              functions.toEffortLevel(_model.effortLevelValue),
                          category:
                              functions.toTaskCategory(_model.categoryValue),
                          status: TaskStatus.pending,
                          isDeleted: false,
                          priority:
                              functions.toTaskPriority(_model.priorityValue),
                          updatedAt: getCurrentTimestamp,
                          updatedByDevice: 'web',
                          version: 1,
                        ));
                        _model.createdTask = TasksRecord.getDocumentFromData(
                            createTasksRecordData(
                              userId: currentUserUid,
                              title: _model.titleFieldTextController.text,
                              dueDate: _model.dueDate != null
                                  ? _model.dueDate
                                  : functions.startOfToday(),
                              effortLevel: functions
                                  .toEffortLevel(_model.effortLevelValue),
                              category: functions
                                  .toTaskCategory(_model.categoryValue),
                              status: TaskStatus.pending,
                              isDeleted: false,
                              priority: functions
                                  .toTaskPriority(_model.priorityValue),
                              updatedAt: getCurrentTimestamp,
                              updatedByDevice: 'web',
                              version: 1,
                            ),
                            tasksRecordReference);

                        await currentUserReference!.update({
                          ...mapToFirestore(
                            {
                              'version': FieldValue.increment(1),
                            },
                          ),
                        });
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Task added',
                              style: TextStyle(
                                color: FlutterFlowTheme.of(context).primaryText,
                              ),
                            ),
                            duration: Duration(milliseconds: 4000),
                            backgroundColor:
                                FlutterFlowTheme.of(context).secondary,
                          ),
                        );
                        unawaited(
                          () async {
                            try {
                              final result = await FirebaseFunctions.instance
                                  .httpsCallable('planTasksByEnergy')
                                  .call({
                                "applySchedule": false,
                                "tzOffsetMinutes": functions.tzOffsetMinutes(),
                              });
                              _model.cloudFunctionlyp =
                                  PlanTasksByEnergyCloudFunctionCallResponse(
                                data: result.data,
                                succeeded: true,
                                resultAsString: result.data.toString(),
                                jsonBody: result.data,
                              );
                            } on FirebaseFunctionsException catch (error) {
                              _model.cloudFunctionlyp =
                                  PlanTasksByEnergyCloudFunctionCallResponse(
                                errorCode: error.code,
                                succeeded: false,
                              );
                            }
                          }(),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Please enter a title',
                              style: TextStyle(
                                color: FlutterFlowTheme.of(context).primaryText,
                              ),
                            ),
                            duration: Duration(milliseconds: 4000),
                            backgroundColor:
                                FlutterFlowTheme.of(context).secondary,
                          ),
                        );
                      }

                      safeSetState(() {});
                    },
                    text: 'Save',
                    options: FFButtonOptions(
                      width: MediaQuery.sizeOf(context).width * 0.7,
                      height: 40.0,
                      padding:
                          EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                      iconPadding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                      color: FlutterFlowTheme.of(context).primary,
                      textStyle:
                          FlutterFlowTheme.of(context).titleSmall.override(
                                font: GoogleFonts.interTight(
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                                color: Colors.white,
                                letterSpacing: 0.0,
                                fontWeight: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .fontStyle,
                              ),
                      elevation: 0.0,
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                if (widget.taskRecord != null)
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 15.0, 0.0, 15.0),
                    child: FFButtonWidget(
                      onPressed: () async {
                        if (functions.isNotBlank(
                            _model.titleFieldTextController.text)!) {
                          _model.latestVersion = await actions.getLatestVersion(
                            _model.createdTask?.reference,
                          );
                          if (_model.latestVersion == _model.loadedVersion) {
                            await widget.taskRecord!.reference.update({
                              ...createTasksRecordData(
                                title: _model.titleFieldTextController.text,
                                priority: _model.createdTask?.priority,
                                effortLevel: _model.createdTask?.effortLevel,
                                category: _model.createdTask?.category,
                                dueDate: _model.dueDate != null
                                    ? _model.dueDate
                                    : functions.startOfToday(),
                                updatedAt: getCurrentTimestamp,
                                updatedByDevice: 'web',
                              ),
                              ...mapToFirestore(
                                {
                                  'version': FieldValue.increment(1),
                                },
                              ),
                            });
                            Navigator.pop(context);
                            unawaited(
                              () async {
                                try {
                                  final result = await FirebaseFunctions
                                      .instance
                                      .httpsCallable('planTasksByEnergy')
                                      .call({
                                    "applySchedule": false,
                                    "tzOffsetMinutes":
                                        functions.tzOffsetMinutes(),
                                  });
                                  _model.cloudFunction =
                                      PlanTasksByEnergyCloudFunctionCallResponse(
                                    data: result.data,
                                    succeeded: true,
                                    resultAsString: result.data.toString(),
                                    jsonBody: result.data,
                                  );
                                } on FirebaseFunctionsException catch (error) {
                                  _model.cloudFunction =
                                      PlanTasksByEnergyCloudFunctionCallResponse(
                                    errorCode: error.code,
                                    succeeded: false,
                                  );
                                }
                              }(),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'This task was changed on another device.',
                                  style: TextStyle(
                                    color: FlutterFlowTheme.of(context)
                                        .primaryText,
                                  ),
                                ),
                                duration: Duration(milliseconds: 4000),
                                backgroundColor:
                                    FlutterFlowTheme.of(context).secondary,
                              ),
                            );
                          }
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Please enter a task title.',
                                style: TextStyle(
                                  color:
                                      FlutterFlowTheme.of(context).primaryText,
                                ),
                              ),
                              duration: Duration(milliseconds: 4000),
                              backgroundColor:
                                  FlutterFlowTheme.of(context).secondary,
                            ),
                          );
                        }

                        safeSetState(() {});
                      },
                      text: 'Save Edits',
                      options: FFButtonOptions(
                        width: MediaQuery.sizeOf(context).width * 0.7,
                        height: 40.0,
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 0.0, 16.0, 0.0),
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        color: Color(0xFF3991EF),
                        textStyle:
                            FlutterFlowTheme.of(context).titleSmall.override(
                                  font: GoogleFonts.interTight(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                                  color: Colors.white,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                        elevation: 0.0,
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
