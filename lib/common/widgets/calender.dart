import 'package:app_smartedu_3220/common/widgets/custom_adaptive_button.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class Calendar extends StatelessWidget {
  final DateTime currentDate;
  final bool? allowOnlyFutureDays;
  final DateTime? selectedDate;
  final DateTime? startDate;
  final DateTime? endDate;
  final void Function(List<DateTime?>) onDateChanged;

  const Calendar({
    super.key,
    required this.currentDate,
    this.selectedDate,
    this.startDate,
    this.endDate,
    required this.onDateChanged,
    this.allowOnlyFutureDays = false,
  });

  @override
  Widget build(BuildContext context) {
    DateTime? currentSelectedDate = selectedDate;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(16.r),
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 361.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CalendarDatePicker2(
                  config: CalendarDatePicker2Config(
                    weekdayLabels: const [
                      'CN',
                      'T2',
                      'T3',
                      'T4',
                      'T5',
                      'T6',
                      'T7',
                    ],
                    firstDayOfWeek: 1,
                    currentDate: selectedDate ?? currentDate,
                    firstDate: startDate ?? DateTime(currentDate.year - 125),
                    lastDate: endDate ?? DateTime(currentDate.year + 5),
                    daySplashColor: Colors.transparent,
                    dayTextStyle: _buildTextStyle(context, fontSize: 20.sp),
                    todayTextStyle: _buildTextStyle(
                      context,
                      fontSize: 20.sp,
                      color: TextColors.textBrandPrimary,
                    ),
                    selectedDayHighlightColor:
                        BackgroundColors.backgroundBrandTertiary,
                    selectedDayTextStyle: _buildTextStyle(
                      context,
                      fontSize: 24.sp,
                      weight: FontWeight.w500,
                      color: TextColors.textBrandPrimary,
                      letterSpacing: 0,
                      height: 25 / 24,
                    ),
                    controlsTextStyle: _buildTextStyle(
                      context,
                      fontSize: 20.sp,
                      color: TextColors.textBrandPrimary,
                    ),
                    yearTextStyle: _buildTextStyle(context, fontSize: 20.sp),
                    monthTextStyle: _buildTextStyle(context, fontSize: 20.sp),
                    yearBuilder:
                        ({
                          decoration,
                          isCurrentYear,
                          isDisabled,
                          isSelected,
                          textStyle,
                          required year,
                        }) => _buildYear(context, year, isSelected ?? false),
                    monthBuilder:
                        ({
                          decoration,
                          isCurrentMonth,
                          isDisabled,
                          isSelected,
                          required month,
                          textStyle,
                        }) => _buildMonth(context, month, isSelected ?? false),
                    dayBuilder:
                        ({
                          required date,
                          decoration,
                          isDisabled,
                          isSelected,
                          isToday,
                          textStyle,
                        }) => _buildDay(
                          context,
                          date,
                          isSelected ?? false,
                          isToday ?? false,
                          isDisabled: allowOnlyFutureDays!
                              ? DateTime(
                                  date.year,
                                  date.month,
                                  date.day,
                                ).isBefore(
                                  DateTime(
                                    currentDate.year,
                                    currentDate.month,
                                    currentDate.day,
                                  ),
                                )
                              : false,
                        ),
                    modePickerBuilder:
                        ({
                          isMonthPicker,
                          required monthDate,
                          required viewMode,
                        }) => _buildModePicker(
                          context,
                          monthDate,
                          isMonthPicker ?? false,
                        ),
                    lastMonthIcon: Icon(
                      Icons.chevron_left,
                      size: 30.sp,
                      color: IconColors.iconBrandPrimary,
                    ),
                    nextMonthIcon: Icon(
                      Icons.chevron_right,
                      size: 30.sp,
                      color: IconColors.iconBrandPrimary,
                    ),
                    weekdayLabelTextStyle: _buildTextStyle(
                      context,
                      fontSize: 13.sp,
                      weight: FontWeight.w600,
                      color: TextColors.textDefaultTertiary,
                      height: 18 / 13,
                      letterSpacing: 0,
                    ),
                    selectableDayPredicate: allowOnlyFutureDays!
                        ? (date) {
                            final normalizedDate = DateTime(
                              date.year,
                              date.month,
                              date.day,
                            );
                            final normalizedCurrentDate = DateTime(
                              currentDate.year,
                              currentDate.month,
                              currentDate.day,
                            );
                            return !normalizedDate.isBefore(
                              normalizedCurrentDate,
                            );
                          }
                        : null,
                  ),
                  value: [currentSelectedDate],
                  onValueChanged: (value) {
                    currentSelectedDate = value.isNotEmpty ? value.first : null;
                    onDateChanged(value);
                  },
                ),
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 16.w),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        width: 0.333.w,
                        color: BorderColors.borderDefaultDefault,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20.h),
                CustomAdaptiveButton(
                  onPressed: () => context.pop(currentSelectedDate),
                  text: 'Áp dụng',
                  width: double.infinity,
                  backgroundColor: BackgroundColors.backgroundButtonPrimary,
                  textColor: TextColors.textButtonPrimary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  TextStyle _buildTextStyle(
    BuildContext context, {
    double fontSize = 20,
    FontWeight weight = FontWeight.w400,
    Color? color,
    double height = 25 / 20,
    double letterSpacing = -0.45,
  }) {
    return TextTheme.of(context).labelSmall!.copyWith(
      fontSize: fontSize.sp,
      fontWeight: weight,
      height: height,
      letterSpacing: letterSpacing.sp,
      color: color ?? TextColors.textDefaultPrimary,
    );
  }

  Widget _buildYear(BuildContext context, int year, bool isSelected) {
    return _buildPickerItem(context, '$year', isSelected);
  }

  Widget _buildMonth(BuildContext context, int month, bool isSelected) {
    const months = [
      'Thg 1',
      'Thg 2',
      'Thg 3',
      'Thg 4',
      'Thg 5',
      'Thg 6',
      'Thg 7',
      'Thg 8',
      'Thg 9',
      'Thg 10',
      'Thg 11',
      'Thg 12',
    ];

    return _buildPickerItem(context, months[month - 1], isSelected);
  }

  Widget _buildPickerItem(BuildContext context, String text, bool isSelected) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.max,
      children: [
        Expanded(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
            decoration: isSelected
                ? BoxDecoration(
                    color: BackgroundColors.backgroundBrandTertiary,
                    borderRadius: BorderRadius.circular(24.r),
                  )
                : null,
            child: Text(
              text,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              softWrap: false,
              style: _buildTextStyle(
                context,
                fontSize: 15.sp,
                weight: isSelected ? FontWeight.w500 : FontWeight.w400,
                color: isSelected
                    ? TextColors.textBrandPrimary
                    : TextColors.textDefaultPrimary,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDay(
    BuildContext context,
    DateTime date,
    bool isSelected,
    bool isToday, {
    bool isDisabled = false,
  }) {
    return Container(
      alignment: Alignment.center,
      decoration: isSelected
          ? BoxDecoration(
              shape: BoxShape.circle,
              color: BackgroundColors.backgroundBrandTertiary,
              border: Border.all(color: Colors.transparent),
            )
          : (isToday
                ? BoxDecoration(
                    color: Colors.transparent,
                    border: Border.all(color: Colors.transparent),
                  )
                : null),
      child: Text(
        '${date.day}',
        style: isDisabled
            ? _buildTextStyle(
                context,
                fontSize: 15.sp,
                color: Color(0xFF8E8E93),
              )
            : isSelected
            ? _buildTextStyle(
                context,
                fontSize: 20.sp,
                weight: FontWeight.w500,
                color: TextColors.textBrandPrimary,
                letterSpacing: 0,
                height: 25 / 20,
              )
            : (isToday
                  ? _buildTextStyle(
                      context,
                      fontSize: 15.sp,
                      color: TextColors.textBrandPrimary,
                    )
                  : _buildTextStyle(context, fontSize: 15.sp)),
      ),
    );
  }

  Widget _buildModePicker(
    BuildContext context,
    DateTime monthDate,
    bool isMonthPicker,
  ) {
    const months = [
      'Tháng 1',
      'Tháng 2',
      'Tháng 3',
      'Tháng 4',
      'Tháng 5',
      'Tháng 6',
      'Tháng 7',
      'Tháng 8',
      'Tháng 9',
      'Tháng 10',
      'Tháng 11',
      'Tháng 12',
    ];
    final text = isMonthPicker
        ? months[monthDate.month - 1]
        : '${monthDate.year}';
    return Row(
      children: [
        Text(
          text,
          style: _buildTextStyle(
            context,
            fontSize: 15.sp,
            weight: FontWeight.w600,
            height: 22 / 17,
            letterSpacing: -0.43,
          ),
        ),
        if (!isMonthPicker)
          Icon(Icons.chevron_right, color: IconColors.iconBrandPrimary),
      ],
    );
  }
}
