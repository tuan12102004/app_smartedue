import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/custom_dropdown.dart';
import 'package:app_smartedu_3220/common/widgets/custom_input_field.dart';
import 'package:app_smartedu_3220/features/product/presentation/pages/product_detail/widgets/title_and_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductDropdownSelector extends StatelessWidget {
  const ProductDropdownSelector({
    super.key,
    required this.name,
    required this.selectBloc,
    required this.items,
    this.value,
  });
  final String name;
  final SelectBloc<int> selectBloc;
  final Map<int, String> items;
  final int? value;

  @override
  Widget build(BuildContext context) {
    return TitleAndContent(
      title: name,
      content: BlocBuilder<SelectBloc<int>, SelectState<int>>(
        bloc: selectBloc,
        builder: (context, state) {
          return items.isNotEmpty
              ? CustomDropdown(
                  items: items,
                  onChanged: (val) {
                    selectBloc.add(Select(value: val ?? 0));
                  },
                  hintText: 'Lựa chọn',
                  value: value,
                )
              : CustomInputField(enabled: false, hintText: 'Không có dữ liệu');
        },
      ),
    );
  }
}
