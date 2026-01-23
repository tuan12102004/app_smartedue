import 'package:app_smartedu_3220/common/widgets/unfocus_widget.dart';
import 'package:app_smartedu_3220/core/layouts/responsive_layout.dart';
import 'package:app_smartedu_3220/features/notification/presentation/pages/notification_detail/layouts/notification_detail_mobile.dart';
import 'package:flutter/material.dart';

class NotificationDetailPage extends StatelessWidget {
  const NotificationDetailPage({super.key, required this.id});
  final int id;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: UnfocusWidget(
        child: ResponsiveLayout(
          mobile: NotificationDetailMobile(id: id),
          tablet: NotificationDetailMobile(id: id),
          desktop: NotificationDetailMobile(id: id),
        ),
      ),
    );
  }
}
