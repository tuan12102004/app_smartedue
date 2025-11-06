import 'package:app_smartedu_3220/common/widgets/custom_adaptive_button.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:flutter/material.dart';

class WalletCustomButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final bool enable;

  const WalletCustomButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.enable = true,
  });

  @override
  Widget build(BuildContext context) {
    return CustomAdaptiveButton(
      onPressed: enable ? onPressed : () {},
      width: double.infinity,
      backgroundColor: enable
          ? BackgroundColors.backgroundButtonPrimary
          : BackgroundColors.backgroundButtonDisabled,
      textColor: enable
          ? TextColors.textButtonPrimary
          : TextColors.textButtonDisabled,
      text: label,
    );
  }
}
