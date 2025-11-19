import 'package:app_smartedu_3220/common/blocs/dialog_observer/dialog_observer_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:app_smartedu_3220/features/account/presentation/blocs/general/general_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';

class FaqDetailMobile extends StatelessWidget {
  const FaqDetailMobile({super.key, required this.id});
  final int id;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<GeneralBloc>()..add(GetSupport(id: id)),
      child: BlocListener<GeneralBloc, GeneralState>(
        listener: (context, state) {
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
          } else if (state.support != null) {
            if (context.mounted) {
              if (sl<DialogObserverBloc>().state.dialogQuantity > 0) {
                context.pop();
              }
            }
          }
        },
        child: Scaffold(
          appBar: CustomAppbar(
            title: Text(
              'Chi tiết',
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                color: Colors.black,
                fontWeight: FontWeight.w600,
              ),
            ),
            visibleBottom: false,
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(16.w),
              child: BlocBuilder<GeneralBloc, GeneralState>(
                builder: (context, state) {
                  if (state.support != null) {
                    return Html(
                      data: state.support!.content,
                      onLinkTap: (url, attributes, element) async {
                        if (url != null) {
                          await openLink(context: context, link: url);
                        }
                      },
                      style: {
                        "p": Style(
                          fontSize: FontSize(16.sp),
                          color: TextColors.textDefaultPrimary,
                          fontWeight: FontWeight.w400,
                        ),
                      },
                    );
                  } else {
                    return SizedBox();
                  }
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
