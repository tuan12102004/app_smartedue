import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../common/blocs/paginator/paginator_bloc.dart';
import '../../../../common/blocs/select/select_bloc.dart';
import '../../../../core/consts/app_colors.dart';
import '../../../../core/usecase/usecase.dart';
import '../../../../core/di/service_locator.dart';

class ScrollDropdown<T> extends StatefulWidget {
  final SelectBloc<int?> bloc;
  final PaginatorBloc<T, NoParam> paginatorBloc;
  final Future<void> Function() loadMoreCallback;
  final String hintText;
  final int? Function(T item) idBuilder;
  final String Function(T item) labelBuilder;
  final bool isEnabled;

  const ScrollDropdown({
    super.key,
    required this.bloc,
    required this.paginatorBloc,
    required this.loadMoreCallback,
    required this.idBuilder,
    required this.labelBuilder,
    required this.hintText,
    this.isEnabled = true,
  });

  @override
  State<ScrollDropdown<T>> createState() => _ScrollDropdownState<T>();
}

class _ScrollDropdownState<T> extends State<ScrollDropdown<T>> {
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _overlayEntry?.remove();
    _scrollController.dispose();
    super.dispose();
  }

  void _toggleDropdown() {
    if (widget.isEnabled == false) return;
    if (_overlayEntry == null) {
      _showDropdown();
    } else {
      _removeDropdown();
    }
  }

  void _showDropdown() {
    final renderBox = context.findRenderObject() as RenderBox;
    final size = renderBox.size;

    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
          _scrollController.position.maxScrollExtent - 50) {
        widget.loadMoreCallback();
      }
    });

    _overlayEntry = OverlayEntry(
      builder: (_) => GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: _removeDropdown,
        child: Stack(
          children: [
            Positioned(
              width: size.width,
              child: CompositedTransformFollower(
                link: _layerLink,
                offset: Offset(0, size.height + 12.h),
                showWhenUnlinked: false,
                child: Material(
                  color: Colors.transparent,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          blurRadius: 12.r,
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12.r),
                      child: Container(
                        constraints: BoxConstraints(maxHeight: 268.h),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(
                            color: BorderColors.borderDefaultDefault,
                          ),
                        ),
                        child:
                            BlocBuilder<
                              PaginatorBloc<T, NoParam>,
                              PaginatorState<T>
                            >(
                              bloc: widget.paginatorBloc,
                              builder: (context, state) {
                                return Scrollbar(
                                  child: ListView.separated(
                                    controller: _scrollController,
                                    padding: EdgeInsets.zero,
                                    physics: const BouncingScrollPhysics(),
                                    itemCount:
                                        state.items.length +
                                        (state.isLoadMore ? 1 : 0),
                                    separatorBuilder: (_, __) => Divider(
                                      height: 1.h,
                                      color: BorderColors.borderDefaultDefault,
                                    ),
                                    itemBuilder: (_, index) {
                                      if (index >= state.items.length) {
                                        return const Padding(
                                          padding: EdgeInsets.all(12),
                                          child: Center(
                                            child: CircularProgressIndicator(),
                                          ),
                                        );
                                      }

                                      final item = state.items[index];
                                      final itemId = widget.idBuilder(item);
                                      final isSelected =
                                          widget.bloc.state.value == itemId;

                                      return CupertinoButton(
                                        color: isSelected
                                            ? ColorRamp.danube500
                                            : ColorRamp.danube50,
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 16.w,
                                          vertical: 11.h,
                                        ),
                                        borderRadius: BorderRadius.zero,
                                        alignment: Alignment.centerLeft,
                                        onPressed: () {
                                          setState(() {
                                            widget.bloc.add(
                                              Select(value: itemId),
                                            );
                                          });
                                          _removeDropdown();
                                        },
                                        child: Row(
                                          children: [
                                            SizedBox(
                                              width: 16.w,
                                              child: Visibility(
                                                visible: isSelected,
                                                child: Icon(
                                                  Icons.check,
                                                  color: IconColors
                                                      .iconButtonPrimary,
                                                  size: 20.sp,
                                                ),
                                              ),
                                            ),
                                            Expanded(
                                              child: Text(
                                                widget.labelBuilder(item),
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodyMedium!
                                                    .copyWith(
                                                      color: isSelected
                                                          ? IconColors
                                                                .iconButtonPrimary
                                                          : IconColors
                                                                .iconBrandPrimary,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                );
                              },
                            ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
  }

  void _removeDropdown() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  String _getHintOrValue() {
    final selectedId = widget.bloc.state.value;
    final items = widget.paginatorBloc.state.items;

    if (selectedId != null) {
      try {
        final match = items.firstWhere(
          (e) => widget.idBuilder(e) == selectedId,
        );
        return widget.labelBuilder(match);
      } catch (e) {}
    }
    return widget.hintText;
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: BlocProvider(
        create: (_) => sl<SelectBloc<bool>>()..add(const Select(value: false)),
        child: BlocBuilder<SelectBloc<bool>, SelectState<bool>>(
          builder: (context, state) {
            return GestureDetector(
              onTap: _toggleDropdown,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 11.h),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    width: 0.5.w,
                    color: state.value == true
                        ? ColorRamp.danube500
                        : const Color(0x56545456),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        _getHintOrValue(),
                        style: widget.bloc.state.value == null
                            ? Theme.of(context).textTheme.bodyMedium!.copyWith(
                                color: TextColors.textDefaultTertiary,
                                fontSize: 17.sp,
                                fontWeight: FontWeight.w400,
                              )
                            : Theme.of(context).textTheme.bodyLarge,
                      ),
                    ),
                    Icon(
                      state.value == true
                          ? Icons.expand_less
                          : Icons.expand_more,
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
