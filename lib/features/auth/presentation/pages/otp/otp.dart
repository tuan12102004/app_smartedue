import 'package:app_smartedu_3220/common/widgets/unfocus_widget.dart';
import 'package:app_smartedu_3220/core/layouts/responsive_layout.dart';
import 'package:app_smartedu_3220/features/auth/presentation/pages/otp/layouts/otp_mobile.dart';
import 'package:flutter/material.dart';

class OtpPage extends StatelessWidget {
  const OtpPage({
    super.key,
    required this.email,
    required this.type,
    required this.onCompleted,
    this.useProfileBloc = false,
  });
  final String email;
  final String type;
  final void Function() onCompleted;
  final bool useProfileBloc;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: UnfocusWidget(
        child: ResponsiveLayout(
          mobile: OtpMobile(
            email: email,
            type: type,
            onCompleted: onCompleted,
            useProfileBloc: useProfileBloc,
          ),
          tablet: OtpMobile(
            email: email,
            type: type,
            onCompleted: onCompleted,
            useProfileBloc: useProfileBloc,
          ),
          desktop: OtpMobile(
            email: email,
            type: type,
            onCompleted: onCompleted,
            useProfileBloc: useProfileBloc,
          ),
        ),
      ),
    );
  }
}
