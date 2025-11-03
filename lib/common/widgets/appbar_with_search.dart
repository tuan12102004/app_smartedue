import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/custom_adaptive_tap_effect.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/common/widgets/custom_input_field.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppbarWithSearch extends StatelessWidget implements PreferredSizeWidget {
  const AppbarWithSearch({
    super.key,
    required this.isSearchBloc,
    required this.searchCon,
    required this.title,
  });
  final SelectBloc<bool> isSearchBloc;
  final TextEditingController searchCon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SelectBloc<bool>, SelectState<bool>>(
      bloc: isSearchBloc,
      builder: (context, state) {
        final isSearching = state.value ?? false;
        return isSearching
            ? PreferredSize(
                preferredSize: preferredSize,
                child: SafeArea(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Row(
                      spacing: 2.w,
                      children: [
                        Expanded(
                          child: CustomInputField(
                            controller: searchCon,
                            hintText: 'Tìm kiếm tên sản phẩm',
                            prefixIcon: Icon(
                              Icons.search,
                              color: IconColors.iconDefaultSecondary,
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 14.w),
                          child: CustomAdaptiveTapEffect(
                            onPressed: () {
                              context.read<SelectBloc<bool>>().add(
                                Select(value: false),
                              );
                              searchCon.clear();
                            },
                            child: Text(
                              'Hủy',
                              style: Theme.of(context).textTheme.bodyLarge!
                                  .copyWith(
                                    fontSize: 15.sp,
                                    color: TextColors.textButtonPlain,
                                    fontWeight: FontWeight.w400,
                                  ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            : CustomAppbar(
                title: Text(
                  title,
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                visibleBottom: false,
                actions: [
                  Padding(
                    padding: EdgeInsets.only(right: 16.w),
                    child: CustomAdaptiveTapEffect(
                      onPressed: () => context.read<SelectBloc<bool>>().add(
                        Select(value: true),
                      ),
                      child: Icon(
                        Icons.search,
                        color: IconColors.iconNavigationBarEnabled,
                        size: 22.w,
                      ),
                    ),
                  ),
                ],
              );
      },
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
