import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/common/entities/product/attribute_variation_entity.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/features/product/presentation/pages/product_detail/widgets/title_and_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductRadioSelector extends StatelessWidget {
  const ProductRadioSelector({
    super.key,
    required this.name,
    required this.selectRadioBloc,
    required this.listChoices,
  });
  final String name;
  final SelectBloc<int> selectRadioBloc;
  final List<AttributeVariationEntity> listChoices;

  @override
  Widget build(BuildContext context) {
    final kW = MediaQuery.of(context).size.width;

    return TitleAndContent(
      title: name,
      content: BlocBuilder<SelectBloc<int>, SelectState<int>>(
        bloc: selectRadioBloc,
        builder: (context, state) {
          final selected = state.value ?? 0;

          return SizedBox(
            height: kW * 0.07,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: listChoices.length,
              separatorBuilder: (context, index) => SizedBox(width: 40.w),
              itemBuilder: (context, index) {
                return _itemChoice(
                  context,
                  selected,
                  listChoices[index].id ?? 0,
                  listChoices[index].name ?? "",
                );
              },
            ),
          );
        },
      ),
    );
  }

  Widget _itemChoice(
    BuildContext context,
    int selected,
    int value,
    String title,
  ) {
    return GestureDetector(
      onTap: () => selectRadioBloc.add(Select(value: value)),
      child: Row(
        spacing: 2.w,
        children: [
          Icon(
            selected == value
                ? Icons.radio_button_checked
                : Icons.radio_button_off,
            color: SpecialColors.specialRadioDefault,
            size: 22.w,
          ),
          Text(
            title,
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              fontSize: 17.sp,
              color: TextColors.textDefaultPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
