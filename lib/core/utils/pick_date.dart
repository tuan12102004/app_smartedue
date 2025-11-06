import 'package:app_smartedu_3220/common/widgets/calender.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

Future<DateTime?> pickDate(
  BuildContext context, {
  DateTime? initialDate,
  DateTime? startDate,
  DateTime? endDate,
  bool? allowOnlyFutureDays = false,
}) async {
  final currentDate = DateTime.now();
  DateTime? selectedDate = initialDate ?? currentDate;

  try {
    final result = await showAdaptiveDialog<DateTime>(
      context: context,
      builder: (context) => Stack(
        children: [
          GestureDetector(
            onTap: () => context.pop(),
            child: Container(
              width: double.infinity,
              height: double.infinity,
              color: Colors.transparent,
            ),
          ),
          Calendar(
            currentDate: currentDate,
            allowOnlyFutureDays: allowOnlyFutureDays,
            selectedDate: selectedDate,
            startDate: startDate,
            endDate: endDate,
            onDateChanged: (value) {
              selectedDate = value.isNotEmpty ? value.first : null;
            },
          ),
        ],
      ),
    );

    return result;
  } catch (e) {
    return null;
  }
}
