import 'package:app_smartedu_3220/common/blocs/dialog_observer/dialog_observer_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:app_smartedu_3220/features/account/presentation/blocs/general/general_bloc.dart';
import 'package:app_smartedu_3220/features/account/presentation/widgets/item_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';

class ContactMobile extends StatelessWidget {
  const ContactMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<GeneralBloc>()..add(GetContact()),
      child: BlocListener<GeneralBloc, GeneralState>(
        listener: _onListenerWhenLoadContact,
        child: Scaffold(
          appBar: CustomAppbar(
            title: Text(
              'Liên hệ hỗ trợ',
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                color: Colors.black,
                fontWeight: FontWeight.w600,
              ),
            ),
            visibleBottom: false,
          ),
          body: SafeArea(
            child: BlocBuilder<GeneralBloc, GeneralState>(
              builder: (context, state) {
                if (state.hotline != null && state.sms != null) {
                  return SingleChildScrollView(
                    padding: EdgeInsets.all(16.w),
                    child: Column(
                      spacing: 20.h,
                      children: [
                        ItemBorder(
                          onPressed: () async => await makePhoneCall(
                            context,
                            phoneNumber: state.hotline != null
                                ? state.hotline!.plainValue ?? ""
                                : "",
                          ),
                          child: Row(
                            spacing: 6.w,
                            children: [
                              Icon(
                                Icons.phone_rounded,
                                color: IconColors.iconDefaultPrimary,
                                size: 24.w,
                              ),
                              Text(
                                "Gọi đến số tổng đài",
                                style: Theme.of(context).textTheme.titleMedium!
                                    .copyWith(
                                      fontSize: 17.sp,
                                      fontWeight: FontWeight.w400,
                                      color: TextColors.textDefaultPrimary,
                                    ),
                              ),
                            ],
                          ),
                        ),
                        ItemBorder(
                          onPressed: () async => await sendSMS(
                            context,
                            phoneNumber: state.sms != null
                                ? state.sms!.plainValue ?? ""
                                : "",
                            message: "",
                          ),
                          child: Row(
                            spacing: 6.w,
                            children: [
                              Icon(
                                Icons.message_rounded,
                                color: IconColors.iconDefaultPrimary,
                                size: 24.w,
                              ),
                              Text(
                                "Nhắn tin cho bộ phận hỗ trợ",
                                style: Theme.of(context).textTheme.titleMedium!
                                    .copyWith(
                                      fontSize: 17.sp,
                                      fontWeight: FontWeight.w400,
                                      color: TextColors.textDefaultPrimary,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                } else {
                  return SizedBox();
                }
              },
            ),
          ),
        ),
      ),
    );
  }

  void _onListenerWhenLoadContact(BuildContext context, GeneralState state) {
    if (state.isLoading) {
      showAppLoading(context);
    } else if (state.failure != null) {
      if (context.mounted) {
        if (sl<DialogObserverBloc>().state.dialogQuantity > 0) {
          context.pop();
        }
        showAppToast(
          context,
          des: state.failure!.err,
          type: ToastificationType.error,
        );
      }
    } else if (state.hotline != null && state.sms != null) {
      if (context.mounted) {
        if (sl<DialogObserverBloc>().state.dialogQuantity > 0) {
          context.pop();
        }
      }
    }
  }
}
