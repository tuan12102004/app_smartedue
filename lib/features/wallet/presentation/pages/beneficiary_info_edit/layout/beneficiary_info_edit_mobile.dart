import 'package:app_smartedu_3220/common/blocs/dialog_observer/dialog_observer_bloc.dart';
import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:app_smartedu_3220/features/account/presentation/blocs/profile/profile_bloc.dart';
import 'package:app_smartedu_3220/features/wallet/presentation/bloc/wallet/wallet_bloc.dart';
import 'package:app_smartedu_3220/features/wallet/presentation/widgets/wallet_widget_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';

class BeneficiaryInfoEditMobile extends StatefulWidget {
  const BeneficiaryInfoEditMobile({super.key});

  @override
  State<BeneficiaryInfoEditMobile> createState() =>
      _BeneficiaryInfoEditMobileState();
}

class _BeneficiaryInfoEditMobileState extends State<BeneficiaryInfoEditMobile> {
  late final SelectBloc<int> _dropDownBloc;
  late final SelectBloc<bool> _markChangeBloc;
  late final WalletBloc _walletBloc;

  final TextEditingController _creditNumberController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();

  final FocusNode _creditNode = FocusNode();
  final FocusNode _nameNode = FocusNode();
  final _profileBloc = sl<ProfileBloc>();

  @override
  void initState() {
    super.initState();
    _markChangeBloc = sl<SelectBloc<bool>>()..add(Select(value: false));
    _dropDownBloc = sl<SelectBloc<int>>();
    _walletBloc = sl<WalletBloc>()..add(GetAllBanks());

    if (_profileBloc.state.profileEntity != null) {
      final profile = _profileBloc.state.profileEntity;
      _dropDownBloc.add(
        SelectEvent.select(
          value: profile!.bank != null ? profile.bank!.id ?? 0 : 0,
        ),
      );

      _creditNumberController.text = profile.bankAccountNumber ?? 'Chưa có';
      _nameController.text = profile.bankAccountName ?? 'Chưa có';
    }
  }

  @override
  void dispose() {
    // _dropDownBloc.close();
    // _markChangeBloc.close();
    // _walletBloc.close();
    // _profileBloc.close();
    _creditNumberController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _dropDownBloc),
        BlocProvider.value(value: _profileBloc),
        BlocProvider.value(value: _walletBloc),
        BlocProvider.value(value: _markChangeBloc),
      ],
      child: BlocListener<ProfileBloc, ProfileState>(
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
          } else if (state.resultUpdateUser) {
            if (context.mounted) {
              if (sl<DialogObserverBloc>().state.dialogQuantity > 0) {
                context.pop();
              }
              context.read<ProfileBloc>().add(GetDetailUser());
            }
          } else if (state.profileEntity != null) {
            if (context.mounted) {
              if (sl<DialogObserverBloc>().state.dialogQuantity > 0) {
                context.pop();
              }
              context.pop();
              showAppToast(
                context,
                des: 'Đã lưu thay đổi',
                type: ToastificationType.success,
              );
            }
          }
        },
        child: BlocBuilder<SelectBloc<int>, SelectState<int>>(
          builder: (context, selectState) {
            return Scaffold(
              appBar: CustomAppbar(
                visibleBottom: false,
                title: Text(
                  'Chỉnh sửa',
                  style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              body: SafeArea(
                child: SingleChildScrollView(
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
                        onChanged: (value) => context
                            .read<SelectBloc<bool>>()
                            .add(Select(value: true)),
                      ),

                      LabelInputSection(
                        label: 'Tên người thụ hưởng',
                        hintText: 'Tên người thụ hưởng',
                        focusNode: _nameNode,
                        controller: _nameController,
                        textInputAction: TextInputAction.done,
                        keyboardType: TextInputType.name,
                        onChanged: (value) => context
                            .read<SelectBloc<bool>>()
                            .add(Select(value: true)),
                      ),

                      BlocBuilder<SelectBloc<bool>, SelectState<bool>>(
                        bloc: _markChangeBloc,
                        builder: (context, state) {
                          return WalletCustomButton(
                            enable: state.value ?? false,
                            onPressed: () {
                              FocusScope.of(context).unfocus();
                              context.read<ProfileBloc>().add(
                                UpdateUser(
                                  fullName: null,
                                  email: null,
                                  phone: null,
                                  bankId: context
                                      .read<SelectBloc<int>>()
                                      .state
                                      .value,
                                  bankAccountNumber: _creditNumberController
                                      .text
                                      .trim(),
                                  bankAccountName: _nameController.text.trim(),
                                ),
                              );
                            },
                            label: 'Cập nhật',
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
