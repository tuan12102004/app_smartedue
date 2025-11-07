import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/common/enums/dialog_type.dart';
import 'package:app_smartedu_3220/common/extensions/string_extension.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:app_smartedu_3220/features/wallet/presentation/widgets/wallet_widget_module.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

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

  // * Fake data, please delete it when you have real data.
  final double money = 900_000_000;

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

  void _onInputChanged(String value) {
    final parsed = value.parseMoney().toDouble();
    final isValid = parsed > 0 && parsed <= money;

    _enableActionBloc.add(SelectEvent.select(value: isValid));
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider.value(value: _enableActionBloc)],
      child: BlocBuilder<SelectBloc<bool>, SelectState<bool>>(
        builder: (context, enableState) {
          return Scaffold(
            appBar: WalletAppBar(label: 'Rút tiền'),
            body: SafeArea(
              child: Padding(
                padding: EdgeInsets.all(16.r),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      WithdrawableBalanceCard(balance: money),

                      SizedBox(height: 16.h),

                      WithdrawAmountCard(
                        controller: _moneyController,
                        focusNode: _moneyNode,
                        currentBalance: money,
                        onChanged: _onInputChanged,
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
                // Todo: CALL API OR SOMETHING HERE

                _moneyNode.unfocus();

                if (_formKey.currentState!.validate()) {
                  final result = _moneyController.text.toString().parseMoney();
                  print(result);

                  // * My code logic: You type money -> press button
                  // * -> call this function -> use result to call bloc event
                  // * -> listener while listen bloc state
                  // * -> showToast if success -> then pop screen

                  // *********.NOT HAVE BLOC NOW. SO CODE BELOW IS DEMO ********.
                  showAppDialog(
                    context,
                    title: 'Thông báo',
                    content: 'Gửi yêu cầu rút tiền thành công',
                    type: DialogType.ok,
                    onConfirm: () {
                      context.pop();
                    },
                  );
                }
              },
            ),
          );
        },
      ),
    );
  }
}
