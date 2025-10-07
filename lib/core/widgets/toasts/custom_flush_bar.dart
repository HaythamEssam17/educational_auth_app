import 'package:another_flushbar/flushbar.dart';
import 'package:flutter/material.dart';

void showFlushBar({
  required BuildContext context,
  required String title,
  required String message,
  Color? color,
}) {
  Flushbar(
    flushbarPosition: FlushbarPosition.TOP,
    title: title,
    message: message,
    safeArea: false,
    duration: const Duration(seconds: 4),
    padding: const EdgeInsets.only(
      top: kToolbarHeight,
      left: 16,
      right: 16,
      bottom: 16,
    ),
  ).show(context);
}
