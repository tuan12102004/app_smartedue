import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class FormatterService {
  FormatterService._();

  // Phone formatter
  static final phoneFormatter = MaskTextInputFormatter(
    mask: '#### ### ###', // 0852 111 685
    filter: {"#": RegExp(r'[0-9]')},
    type: MaskAutoCompletionType.lazy,
  );

  static final creditFormatter = MaskTextInputFormatter(
    mask: '### ### ###', // 123 456 789
    filter: {"#": RegExp(r'[0-9]')},
    type: MaskAutoCompletionType.lazy,
  );

  // Pin code formatter
  static final pinCodeFormatter = MaskTextInputFormatter(
    mask: "######",
    filter: {"#": RegExp(r'[0-9]')},
    type: MaskAutoCompletionType.lazy,
  );

  // Time formatter
  static final timeFormatter = MaskTextInputFormatter(
    mask: "XX",
    filter: {"X": RegExp(r'[0-9]')},
    type: MaskAutoCompletionType.lazy,
  );

  // Currency formatter
  static final moneyFormatter = TextInputFormatter.withFunction((
    oldValue,
    newValue,
  ) {
    final raw = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (raw.isEmpty) {
      return const TextEditingValue(
        text: '',
        selection: TextSelection.collapsed(offset: 0),
      );
    }

    final cursorFromRight =
        newValue.text.length - newValue.selection.extentOffset;

    final n = int.parse(raw);
    final formatted = NumberFormat.decimalPattern('vi').format(n);

    final newOffset = (formatted.length - cursorFromRight).clamp(
      0,
      formatted.length,
    );
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: newOffset),
    );
  });
}
