import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/utils/get_adaptive_back_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WalletAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String label;
  final bool showLeading;
  final bool showTrailing;
  final bool showMoreAction;
  final VoidCallback? onMorePressed;
  final bool showEditAction;
  final VoidCallback? onEditPressed;
  final bool showFilterAction;
  final VoidCallback? onFilterPressed;
  final bool showBorder;

  const WalletAppBar({
    super.key,
    required this.label,
    this.showLeading = true,
    this.showTrailing = false,
    this.showMoreAction = false,
    this.onMorePressed,
    this.showEditAction = false,
    this.onEditPressed,
    this.showFilterAction = false,
    this.onFilterPressed,
    this.showBorder = true,
  });

  double get borderWidth => 0.333.w;

  @override
  Widget build(BuildContext context) {
    return PreferredSize(
      preferredSize: preferredSize,
      child: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            border: showBorder
                ? Border(
                    bottom: BorderSide(
                      width: borderWidth,
                      color: BorderColors.borderDefaultDefault,
                    ),
                  )
                : null,
          ),
          height: kToolbarHeight,
          child: Stack(
            children: [
              if (showLeading)
                Positioned(
                  left: 16.w,
                  top: 11.h,
                  bottom: 11.h,
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(
                      getAdaptiveBackIcon(context),
                      size: 22.sp,
                      color: IconColors.iconNavigationBarEnabled,
                    ),
                  ),
                ),

              Center(
                child: Text(
                  label,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    color: TextColors.textNavigationBarDefault,
                    fontSize: 17.sp,
                    fontWeight: FontWeight.w600,
                    height: (22 / 17).sp,
                    letterSpacing: -0.43.sp,
                  ),
                ),
              ),

              if (showTrailing)
                Positioned(
                  right: 16.w,
                  top: 11.h,
                  bottom: 11.h,
                  child: Row(
                    children: [
                      if (showMoreAction)
                        _buildActionIcon(
                          icon: Icons.more_vert,
                          onPressed: onMorePressed ?? () {},
                        ),
                      if (showEditAction)
                        _buildActionIcon(
                          icon: Icons.edit,
                          onPressed: onEditPressed ?? () {},
                        ),
                      if (showFilterAction)
                        _buildActionIcon(
                          icon: Icons.filter_list,
                          onPressed: onFilterPressed ?? () {},
                        ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => Size(double.infinity, kToolbarHeight + borderWidth);
}

Widget _buildActionIcon({
  required IconData icon,
  required VoidCallback onPressed,
}) {
  return InkWell(
    borderRadius: BorderRadius.circular(99.r),
    onTap: onPressed,
    child: Padding(
      padding: const EdgeInsets.all(2.0),
      child: Icon(
        icon,
        size: 22.sp,
        color: IconColors.iconNavigationBarEnabled,
      ),
    ),
  );
}
