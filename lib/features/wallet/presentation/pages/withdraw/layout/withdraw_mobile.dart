import 'package:app_smartedu_3220/common/blocs/dialog_observer/dialog_observer_bloc.dart';
import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/common/extensions/string_extension.dart';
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

class WithdrawMobile extends StatefulWidget {
  const WithdrawMobile({super.key});

  @override
  State<WithdrawMobile> createState() => _WithdrawMobileState();
}

class _WithdrawMobileState extends State<WithdrawMobile> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _moneyController = TextEditingController();
  final FocusNode _moneyNode = FocusNode();

  late final SelectBloc<bool> _enableActionBloc;

  @override
  void initState() {
    super.initState();

    _enableActionBloc = sl<SelectBloc<bool>>();
    _enableActionBloc.add(SelectEvent.select(value: false));
  }

  @override
  void dispose() {
    _moneyController.dispose();
    _moneyNode.dispose();

    _enableActionBloc.close();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: _enableActionBloc),
        BlocProvider.value(value: sl<WalletBloc>()),
        BlocProvider.value(value: sl<ProfileBloc>()),
      ],
      child: BlocListener<WalletBloc, WalletState>(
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
          } else if (state.isRequestWithdrawSuccess) {
            if (context.mounted) {
              if (sl<DialogObserverBloc>().state.dialogQuantity > 0) {
                context.pop();
              }
              context.pop();
            }
          }
        },
        child: BlocBuilder<SelectBloc<bool>, SelectState<bool>>(
          builder: (context, enableState) {
            return BlocBuilder<WalletBloc, WalletState>(
              builder: (context, walletState) {
                return Scaffold(
                  // appBar: WalletAppBar(label: 'Rút tiền'),
                  appBar: CustomAppbar(
                    visibleBottom: false,
                    title: Text(
                      'Rút tiền',
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                        color: Colors.black,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  body: SafeArea(
                    child: Padding(
                      padding: EdgeInsets.all(16.r),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            WithdrawableBalanceCard(
                              balance: walletState.balance!.walletVnd ?? 0,
                            ),
                            SizedBox(height: 16.h),
                            WithdrawAmountCard(
                              controller: _moneyController,
                              focusNode: _moneyNode,
                              currentBalance:
                                  walletState.balance!.walletVnd ?? 0,
                              onChanged: (String value) {
                                final parsed = value.parseMoney().toDouble();
                                final isValid =
                                    parsed > 0 &&
                                    parsed <=
                                        (walletState.balance!.walletVnd ?? 0);

                                _enableActionBloc.add(
                                  SelectEvent.select(value: isValid),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  bottomNavigationBar: WithdrawActionBottom(
                    enable: enableState.maybeMap(
                      (value) => value.value ?? false,
                      orElse: () => false,
                    ),
                    onPressed: () {
                      _moneyNode.unfocus();
                      if (_formKey.currentState!.validate()) {
                        final result = _moneyController.text
                            .toString()
                            .parseMoney();
                        final profileDetail = context
                            .read<ProfileBloc>()
                            .state
                            .profileEntity;

                        if (result != 0 &&
                            profileDetail != null &&
                            profileDetail.bank != null) {
                          context.read<WalletBloc>().add(
                            RequestWithdraw(
                              amount: result,
                              bankId: profileDetail.bank!.id ?? 0,
                              bankAccountNumber:
                                  profileDetail.bankAccountNumber ?? '',
                            ),
                          );
                        }
                      }
                    },
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
