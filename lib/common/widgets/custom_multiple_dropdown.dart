import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../blocs/select/select_bloc.dart';

class CustomMultipleDropdown<T> extends StatefulWidget {
  const CustomMultipleDropdown({
    super.key,
    required this.items,
    this.values = const [],
    required this.onChanged,
    required this.hintText,
    this.hintStyle,
    this.paddingDropdownItems,
    this.paddingButton,
    this.backgroundColorButton,
    this.borderRadiusButton,
    this.borderButton,
    this.suffixIconActive,
    this.suffixIconInActive,
    this.offset,
    this.maxHeightDropdown,
    this.shadowColor = BorderColors.borderDefaultDefault,
    this.prefixIcon,
    this.trailingWidgets = const [],
    this.isEnabled = true,
    this.showSelectedCount = true,
    this.maxSelection,
  });

  final Map<T, String> items;
  final List<Widget> trailingWidgets;
  final List<T> values;
  final void Function(List<T>) onChanged;
  final String hintText;
  final TextStyle? hintStyle;
  final EdgeInsetsGeometry? paddingDropdownItems;
  final EdgeInsetsGeometry? paddingButton;
  final Color? backgroundColorButton;
  final BorderRadius? borderRadiusButton;
  final BoxBorder? borderButton;
  final IconData? suffixIconActive;
  final IconData? suffixIconInActive;
  final Offset? offset;
  final double? maxHeightDropdown;
  final Color shadowColor;
  final Widget? prefixIcon;
  final bool isEnabled;
  final bool showSelectedCount;
  final int? maxSelection;

  @override
  State<CustomMultipleDropdown<T>> createState() =>
      _CustomMultipleDropdownState<T>();
}

class _CustomMultipleDropdownState<T> extends State<CustomMultipleDropdown<T>> {
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  late List<T> _selectedValues;

  @override
  void initState() {
    super.initState();
    _selectedValues = List.from(widget.values);
    _garbageCollectOverlay();
  }

  void _garbageCollectOverlay() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _overlayEntry != null && !_overlayEntry!.mounted) {
        _overlayEntry = null;
      }
    });
  }

  @override
  void didUpdateWidget(CustomMultipleDropdown<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Đồng bộ state khi widget.values thay đổi từ bên ngoài
    if (oldWidget.values != widget.values) {
      setState(() {
        _selectedValues = List.from(widget.values);
      });
    }
  }

  @override
  void dispose() {
    _overlayEntry?.remove();
    _overlayEntry = null;
    super.dispose();
  }

  void _toggleDropdown(BuildContext context) {
    if (!widget.isEnabled) return;

    if (_overlayEntry == null) {
      _showDropdown(context);
    } else {
      _removeDropdown(context);
    }
  }

  void _showDropdown(BuildContext context) {
    final RenderBox renderBox = context.findRenderObject() as RenderBox;
    final Size size = renderBox.size;

    final List<MapEntry<T, String>> convertItems = widget.items.entries
        .map((el) => MapEntry(el.key, el.value))
        .toList();

    _overlayEntry = OverlayEntry(
      builder: (_) => GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () => _removeDropdown(context),
        child: StatefulBuilder(
          builder: (context, setOverlayState) {
            return Stack(
              children: [
                Positioned(
                  width: size.width,
                  child: CompositedTransformFollower(
                    link: _layerLink,
                    offset: widget.offset ?? Offset(0, size.height + 12.h),
                    showWhenUnlinked: false,
                    child: Material(
                      color: Colors.transparent,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 400),
                        height: widget.maxHeightDropdown,
                        decoration: BoxDecoration(
                          borderRadius:
                              widget.borderRadiusButton ??
                              BorderRadius.circular(12.r),
                          border: Border.all(
                            width: 1.w,
                            color: BorderColors.borderDefaultDefault,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: widget.shadowColor,
                              blurRadius: 12.r,
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius:
                              widget.borderRadiusButton ??
                              BorderRadius.circular(12.r),
                          child: Column(
                            children: [
                              Expanded(
                                child: Scrollbar(
                                  child: ListView.separated(
                                    padding: EdgeInsets.zero,
                                    shrinkWrap: true,
                                    physics: const BouncingScrollPhysics(),
                                    separatorBuilder: (_, index) => Divider(
                                      height: 1.h,
                                      color: BorderColors.borderDefaultDefault,
                                    ),
                                    itemBuilder: (_, index) {
                                      final bool isSelected = _selectedValues
                                          .contains(convertItems[index].key);
                                      final bool canSelect =
                                          widget.maxSelection == null ||
                                          _selectedValues.length <
                                              widget.maxSelection! ||
                                          isSelected;

                                      return CupertinoButton(
                                        color: isSelected
                                            ? ColorRamp.danube500
                                            : ColorRamp.danube50,
                                        borderRadius: BorderRadius.zero,
                                        padding:
                                            widget.paddingDropdownItems ??
                                            EdgeInsets.symmetric(
                                              horizontal: 16.w,
                                              vertical: 11.h,
                                            ),
                                        alignment: Alignment.centerLeft,
                                        onPressed: canSelect
                                            ? () {
                                                final newValues = List<T>.from(
                                                  _selectedValues,
                                                );

                                                if (newValues.contains(
                                                  convertItems[index].key,
                                                )) {
                                                  newValues.remove(
                                                    convertItems[index].key,
                                                  );
                                                } else {
                                                  if (widget.maxSelection ==
                                                          null ||
                                                      newValues.length <
                                                          widget
                                                              .maxSelection!) {
                                                    newValues.add(
                                                      convertItems[index].key,
                                                    );
                                                  }
                                                }

                                                // Update overlay state immediately
                                                setOverlayState(() {
                                                  _selectedValues = newValues;
                                                });

                                                // Then notify parent
                                                widget.onChanged(newValues);

                                                // Also update main widget state
                                                setState(() {});
                                              }
                                            : null,
                                        child: Row(
                                          spacing: 6.w,
                                          children: [
                                            Expanded(
                                              child: Text(
                                                convertItems[index].value,
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodyMedium!
                                                    .copyWith(
                                                      color: isSelected
                                                          ? IconColors
                                                                .iconButtonPrimary
                                                          : canSelect
                                                          ? IconColors
                                                                .iconBrandPrimary
                                                          : IconColors
                                                                .iconDefaultSecondary,
                                                    ),
                                              ),
                                            ),
                                            if (widget
                                                    .trailingWidgets
                                                    .isNotEmpty &&
                                                widget.trailingWidgets
                                                        .elementAtOrNull(
                                                          index,
                                                        ) !=
                                                    null)
                                              widget.trailingWidgets[index],
                                          ],
                                        ),
                                      );
                                    },
                                    itemCount: convertItems.length,
                                  ),
                                ),
                              ),
                              if (_selectedValues.isNotEmpty)
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 16.w,
                                    vertical: 12.h,
                                  ),
                                  decoration: BoxDecoration(
                                    color: ColorRamp.danube50,
                                    border: Border(
                                      top: BorderSide(
                                        width: 1.w,
                                        color:
                                            BorderColors.borderDefaultDefault,
                                      ),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        '${_selectedValues.length} đã chọn',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium!
                                            .copyWith(
                                              color:
                                                  IconColors.iconBrandPrimary,
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                      CupertinoButton(
                                        padding: EdgeInsets.zero,
                                        onPressed: () {
                                          setOverlayState(() {
                                            _selectedValues.clear();
                                          });
                                          widget.onChanged(_selectedValues);
                                          setState(() {});
                                        },
                                        minimumSize: Size(0, 0),
                                        child: Text(
                                          'Xóa tất cả',
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall!
                                              .copyWith(
                                                color: ColorRamp.danube500,
                                                fontWeight: FontWeight.w500,
                                              ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );

    if (_overlayEntry != null) {
      Overlay.of(context).insert(_overlayEntry!);
      context.read<SelectBloc<bool>>().add(const Select(value: true));
    }
  }

  void _removeDropdown(BuildContext context) {
    _overlayEntry?.remove();
    _overlayEntry = null;
    context.read<SelectBloc<bool>>().add(const Select(value: false));
  }

  String _getHintOrValue() {
    if (_selectedValues.isEmpty) {
      return widget.hintText;
    }

    if (widget.showSelectedCount) {
      return '${_selectedValues.length} mục đã chọn';
    }

    final selectedNames = _selectedValues
        .map((v) => widget.items[v])
        .where((name) => name != null)
        .take(3)
        .join(', ');

    if (_selectedValues.length > 3) {
      return '$selectedNames...';
    }

    return selectedNames;
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: BlocProvider(
        create: (context) =>
            sl<SelectBloc<bool>>()..add(const Select(value: false)),
        child: BlocBuilder<SelectBloc<bool>, SelectState<bool>>(
          builder: (context, state) {
            return GestureDetector(
              onTap: () => _toggleDropdown(context),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                alignment: Alignment.center,
                padding:
                    widget.paddingButton ??
                    EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                decoration: BoxDecoration(
                  borderRadius:
                      widget.borderRadiusButton ?? BorderRadius.circular(12.r),
                  color: widget.backgroundColorButton ?? Colors.white,
                  border:
                      widget.borderButton ??
                      Border.all(
                        width: 0.5.w,
                        color: state.value == true
                            ? ColorRamp.danube500
                            : const Color(0x56545456),
                      ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    if (widget.prefixIcon != null)
                      Padding(
                        padding: EdgeInsets.only(right: 4.w),
                        child: widget.prefixIcon!,
                      ),
                    Expanded(
                      child: Text(
                        _getHintOrValue(),
                        style: _selectedValues.isNotEmpty
                            ? Theme.of(context).textTheme.bodyLarge
                            : (widget.hintStyle ??
                                  Theme.of(
                                    context,
                                  ).textTheme.bodyMedium!.copyWith(
                                    color: TextColors.textDefaultTertiary,
                                    fontSize: 17.sp,
                                    fontWeight: FontWeight.w400,
                                  )),
                      ),
                    ),
                    SizedBox(width: 4.w),
                    Icon(
                      state.value == true
                          ? (widget.suffixIconActive ?? Icons.expand_less)
                          : (widget.suffixIconInActive ?? Icons.expand_more),
                      size: 22.sp,
                      color: state.value == true
                          ? IconColors.iconBrandPrimary
                          : IconColors.iconDefaultSecondary,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
