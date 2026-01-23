import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

Future<DateTime?> pickDate({
  required BuildContext context,
  DateTime? initialDate,
  DateTime? firstDate,
  DateTime? lastDate,
}) async {
  DateTime? tempSelected = initialDate;

  final result = await showDialog<DateTime?>(
    context: context,
    barrierDismissible: true,
    builder: (_) {
      return AlertDialog(
        content: SizedBox(
          width: 400,
          height: 300,
          child: SfDateRangePicker(
            selectionMode: DateRangePickerSelectionMode.single,
            view: DateRangePickerView.month,
            selectionShape: DateRangePickerSelectionShape.rectangle,
            backgroundColor: Colors.white,
            initialSelectedDate: initialDate,
            initialDisplayDate: initialDate,
            minDate: firstDate,
            maxDate: lastDate,
            onSelectionChanged: (args) {
              if (args.value is DateTime) {
                tempSelected = args.value;
              }
            },
            showActionButtons: true,
            confirmText: "OK",
            cancelText: "Hủy",
            onCancel: () {
              context.pop(null);
            },
            onSubmit: (_) {
              context.pop(tempSelected);
            },
            headerStyle: const DateRangePickerHeaderStyle(
              backgroundColor: Colors.white,
              textStyle: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      );
    },
  );

  return result;
}
