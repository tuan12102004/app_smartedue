import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/features/wallet/presentation/widgets/wallet_widget_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class BeneficiaryInfoEditMobile extends StatefulWidget {
  const BeneficiaryInfoEditMobile({super.key});

  @override
  State<BeneficiaryInfoEditMobile> createState() =>
      _BeneficiaryInfoEditMobileState();
}

class _BeneficiaryInfoEditMobileState extends State<BeneficiaryInfoEditMobile> {
  late final SelectBloc<int> _dropDownBloc;

  final TextEditingController _creditNumberController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();

  final FocusNode _creditNode = FocusNode();
  final FocusNode _nameNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _dropDownBloc = sl<SelectBloc<int>>();

    // Todo: fix it to user bank if you had real data
    _dropDownBloc.add(SelectEvent.select(value: 0));

    _creditNumberController.text = '090909090909';
    _nameController.text = 'Nguyễn Thanh Thành';
  }

  @override
  void dispose() {
    _dropDownBloc.close();

    _creditNumberController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _dropDownBloc,
      child: BlocBuilder<SelectBloc<int>, SelectState<int>>(
        builder: (context, selectState) {
          return Scaffold(
            appBar: WalletAppBar(label: 'Chỉnh sửa', showTrailing: false),
            body: SafeArea(
              child: Padding(
                padding: EdgeInsets.all(16.r),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 20.h,
                  children: [
                    LabelDropdownSection(
                      label: 'Ngân hàng',
                      hintText: 'Mevivu Bank',
                    ),

                    LabelInputSection(
                      label: 'Số tài khoản',
                      hintText: 'Số tài khoản',
                      focusNode: _creditNode,
                      controller: _creditNumberController,
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.number,
                      onEditingComplete: () {
                        Focus.of(context).requestFocus(_nameNode);
                      },
                    ),

                    LabelInputSection(
                      label: 'Tên người thụ hưởng',
                      hintText: 'Tên người thụ hưởng',
                      focusNode: _nameNode,
                      controller: _nameController,
                      textInputAction: TextInputAction.done,
                      keyboardType: TextInputType.name,
                    ),

                    // Todo: Create a cubit with enable button variable = false
                    // Todo: and storage update infomation to cubit state.
                    // Todo: Then when change info, update to cubit for emit new state
                    // Todo: and set enable button variable = true
                    WalletCustomButton(
                      enable: false,
                      onPressed: () {
                        context.pop();
                      },
                      label: 'Cập nhật',
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
