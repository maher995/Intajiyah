import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import '/flutter_flow/custom_functions.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/auth/firebase_auth/auth_util.dart';

DateTime? suggestSmartSchedule(
  String? taskPriority,
  String? userPeakEnergy,
  int? taskDurationMinutes,
) {
// Baseline hours based on energy
  int baselineHour = 9; // Default to morning
  if (userPeakEnergy == 'afternoon') {
    baselineHour = 14;
  } else if (userPeakEnergy == 'evening') {
    baselineHour = 18;
  }

  // Priority logic
  if (taskPriority == 'high') {
    // No change to baseline
  } else if (taskPriority == 'medium') {
    baselineHour += 2;
  } else if (taskPriority == 'low') {
    baselineHour += 4;
  }

  // Calculate the start time for the task
  DateTime now = DateTime.now();
  DateTime scheduledTime = DateTime(now.year, now.month, now.day, baselineHour);

  // Adjust for task duration if provided
  if (taskDurationMinutes != null) {
    scheduledTime = scheduledTime.add(Duration(minutes: taskDurationMinutes));
  }

  return scheduledTime;
}
