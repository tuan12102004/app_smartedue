import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/custom_adaptive_button.dart';
import 'package:app_smartedu_3220/common/widgets/custom_adaptive_tap_effect.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/common/widgets/custom_search_field.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class FaqMobile extends StatefulWidget {
  const FaqMobile({super.key});

  @override
  State<FaqMobile> createState() => _FaqMobileState();
}

class _FaqMobileState extends State<FaqMobile> {
  final _searchCon = TextEditingController();

  @override
  void dispose() {
    _searchCon.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<SelectBloc<bool>>(),
      child: Scaffold(
        appBar: CustomAppbar(
          title: Text(
            'Câu hỏi thường gặp',
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              color: Colors.black,
              fontWeight: FontWeight.w600,
            ),
          ),
          visibleBottom: false,
        ),
        body: SafeArea(
          child: Column(
            children: [
              BlocBuilder<SelectBloc<bool>, SelectState<bool>>(
                builder: (context, state) {
                  final isFocused = state.value ?? false;
                  return Padding(
                    padding: EdgeInsets.all(16.w),
                    child: Row(
                      spacing: 12.w,
                      children: [
                        Expanded(
                          child: Focus(
                            onFocusChange: (focused) {
                              context.read<SelectBloc<bool>>().add(
                                Select(value: focused),
                              );
                            },
                            child: CustomSearchField(
                              hintText: 'Tìm câu hỏi',
                              controller: _searchCon,
                            ),
                          ),
                        ),
                        if (isFocused)
                          CustomAdaptiveButton(
                            onPressed: () {
                              _searchCon.clear();
                              FocusScope.of(context).unfocus();
                              context.read<SelectBloc<bool>>().add(
                                const Select(value: false),
                              );
                            },
                            text: 'Hủy',
                            backgroundColor:
                                BackgroundColors.backgroundButtonSecondary,
                            textColor: TextColors.textButtonSecondary,
                            radius: 40.r,
                          ),
                      ],
                    ),
                  );
                },
              ),
              Expanded(
                child: ListView.separated(
                  padding: EdgeInsets.symmetric(
                    vertical: 8.h,
                    horizontal: 16.w,
                  ),
                  itemBuilder: (context, index) {
                    return CustomAdaptiveTapEffect(
                      onPressed: () {
                        context.push("/account/faq-detail");
                      },
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 16.h),
                        child: Row(
                          spacing: 12.w,
                          children: [
                            Expanded(
                              child: Text(
                                "Thay đổi mật khẩu",
                                style: Theme.of(context).textTheme.titleMedium!
                                    .copyWith(
                                      fontSize: 17.sp,
                                      fontWeight: FontWeight.w400,
                                      color: TextColors.textDefaultPrimary,
                                    ),
                              ),
                            ),
                            Icon(
                              Icons.chevron_right_rounded,
                              size: 24.w,
                              color: IconColors.iconDefaultPrimary,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  separatorBuilder: (context, index) => SizedBox(height: 12.h),
                  itemCount: 10,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
