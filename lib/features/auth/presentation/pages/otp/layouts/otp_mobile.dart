import 'package:app_smartedu_3220/common/blocs/count_down/count_down_bloc.dart';
import 'package:app_smartedu_3220/common/blocs/dialog_observer/dialog_observer_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/custom_adaptive_button.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/common/widgets/custom_otpcode_field.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/consts/app_vectors.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:app_smartedu_3220/features/account/presentation/blocs/profile/profile_bloc.dart';
import 'package:app_smartedu_3220/features/auth/presentation/blocs/otp/otp_bloc.dart';
import 'package:app_smartedu_3220/features/auth/presentation/widgets/logo_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:toastification/toastification.dart';

class OtpMobile extends StatefulWidget {
  const OtpMobile({
    super.key,
    required this.email,
    required this.type,
    required this.onCompleted,
    this.useProfileBloc = false,
  });
  final String email;
  final String type;
  final void Function() onCompleted;
  final bool useProfileBloc;

  @override
  State<OtpMobile> createState() => _OtpMobileState();
}

class _OtpMobileState extends State<OtpMobile> {
  @override
  Widget build(BuildContext context) {
    final otpBloc = sl<OtpBloc>()..add(SendOtp(email: widget.email));

    final child = BlocListener<OtpBloc, OtpState>(
      listener: _onListenToTheEventWhenVerifyOtp,
      child: _buildScaffold(),
    );

    if (widget.useProfileBloc) {
      return MultiBlocProvider(
        providers: [
          BlocProvider.value(value: sl<ProfileBloc>()),
          BlocProvider(create: (_) => otpBloc),
        ],
        child: BlocListener<ProfileBloc, ProfileState>(
          bloc: sl<ProfileBloc>(),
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
                showAppToast(
                  context,
                  des: 'Cập nhật thành công',
                  type: ToastificationType.success,
                );
                context.go('/home');
              }
            }
          },
          child: child,
        ),
      );
    }

    return BlocProvider(create: (context) => otpBloc, child: child);
    // return BlocProvider(
    //   create: (context) => sl<OtpBloc>()..add(SendOtp(email: widget.email)),
    //   child: BlocListener<OtpBloc, OtpState>(
    //     listener: _onListenToTheEventWhenVerifyOtp,
    //     child: Scaffold(
    //       appBar: CustomAppbar(
    //         title: Text(
    //           'Xác thực',
    //           style: Theme.of(context).textTheme.bodyLarge!.copyWith(
    //             color: Colors.black,
    //             fontWeight: FontWeight.w600,
    //           ),
    //         ),
    //         visibleBottom: false,
    //       ),
    //       body: SafeArea(
    //         child: SingleChildScrollView(
    //           padding: EdgeInsets.all(16.w),
    //           child: SizedBox(
    //             width: double.infinity,
    //             child: Column(
    //               spacing: 20.h,
    //               children: [
    //                 widget.type.contains('authen')
    //                     ? LogoWidget()
    //                     : SvgPicture.asset(
    //                         AppVectors.calendar,
    //                         width: 190.w,
    //                         fit: BoxFit.cover,
    //                       ),
    //                 Column(
    //                   spacing: 16.h,
    //                   children: [
    //                     Column(
    //                       spacing: 8.h,
    //                       children: [
    //                         Text(
    //                           'Nhập mã xác thực',
    //                           style: Theme.of(context).textTheme.titleLarge!
    //                               .copyWith(
    //                                 fontWeight: FontWeight.w700,
    //                                 color: TextColors.textDefaultPrimary,
    //                               ),
    //                           textAlign: TextAlign.center,
    //                         ),
    //                         Text(
    //                           'Một mã xác thực đã được gửi đến email ${widget.email.replaceRange(0, 7, "*****")}, vui lòng kiểm tra email của bạn.',
    //                           style: Theme.of(context).textTheme.bodyLarge!
    //                               .copyWith(
    //                                 fontWeight: FontWeight.w400,
    //                                 color: TextColors.textDefaultPrimary,
    //                               ),
    //                           textAlign: TextAlign.center,
    //                         ),
    //                       ],
    //                     ),
    //                     BlocBuilder<OtpBloc, OtpState>(
    //                       builder: (context, state) {
    //                         return CustomOtpcodeField(
    //                           onCompleted: (val) {
    //                             context.read<OtpBloc>().add(
    //                               VerifyOtp(otp: val, email: widget.email),
    //                             );
    //                           },
    //                         );
    //                       },
    //                     ),
    //                     BlocProvider(
    //                       create: (context) => sl<CountDownBloc>()
    //                         ..add(CountDownEvent.startCountdown(second: 60)),
    //                       child: BlocBuilder<CountDownBloc, CountDownState>(
    //                         builder: (context, state) {
    //                           return state.whenOrNull(
    //                                 remainingTime: (time, isActive) {
    //                                   final disabled = isActive;

    //                                   return CustomAdaptiveButton(
    //                                     width: double.infinity,
    //                                     onPressed: disabled
    //                                         ? () {}
    //                                         : () {
    //                                             context.read<CountDownBloc>().add(
    //                                               CountDownEvent.startCountdown(
    //                                                 second: 60,
    //                                               ),
    //                                             );
    //                                             context.read<OtpBloc>().add(
    //                                               SendOtp(email: widget.email),
    //                                             );
    //                                           },
    //                                     text: disabled
    //                                         ? 'Gửi lại mã mới ($time)'
    //                                         : 'Gửi lại mã mới',
    //                                     backgroundColor: disabled
    //                                         ? BackgroundColors
    //                                               .backgroundButtonSecondary
    //                                         : null,
    //                                     textColor: disabled
    //                                         ? TextColors.textButtonDisabled
    //                                         : Colors.white,
    //                                   );
    //                                 },
    //                               ) ??
    //                               CustomAdaptiveButton(
    //                                 width: double.infinity,
    //                                 onPressed: () {
    //                                   print("object");
    //                                 },
    //                                 text: 'Gửi lại mã mới',
    //                                 textColor: Colors.white,
    //                               );
    //                         },
    //                       ),
    //                     ),
    //                   ],
    //                 ),
    //               ],
    //             ),
    //           ),
    //         ),
    //       ),
    //     ),
    //   ),
    // );
  }

  Widget _buildScaffold() {
    return Scaffold(
      appBar: CustomAppbar(
        title: Text(
          'Xác thực',
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        visibleBottom: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(16.w),
          child: SizedBox(
            width: double.infinity,
            child: Column(
              spacing: 20.h,
              children: [
                widget.type.contains('authen')
                    ? LogoWidget()
                    : SvgPicture.asset(
                        AppVectors.calendar,
                        width: 190.w,
                        fit: BoxFit.cover,
                      ),
                Column(
                  spacing: 16.h,
                  children: [
                    Column(
                      spacing: 8.h,
                      children: [
                        Text(
                          'Nhập mã xác thực',
                          style: Theme.of(context).textTheme.titleLarge!
                              .copyWith(
                                fontWeight: FontWeight.w700,
                                color: TextColors.textDefaultPrimary,
                              ),
                          textAlign: TextAlign.center,
                        ),
                        Text(
                          'Một mã xác thực đã được gửi đến email ${widget.email.replaceRange(0, 7, "*****")}, vui lòng kiểm tra email của bạn.',
                          style: Theme.of(context).textTheme.bodyLarge!
                              .copyWith(
                                fontWeight: FontWeight.w400,
                                color: TextColors.textDefaultPrimary,
                              ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                    BlocBuilder<OtpBloc, OtpState>(
                      builder: (context, state) {
                        return CustomOtpcodeField(
                          onCompleted: (val) {
                            context.read<OtpBloc>().add(
                              VerifyOtp(otp: val, email: widget.email),
                            );
                          },
                        );
                      },
                    ),
                    BlocProvider(
                      create: (context) =>
                          sl<CountDownBloc>()
                            ..add(CountDownEvent.startCountdown(second: 60)),
                      child: BlocBuilder<CountDownBloc, CountDownState>(
                        builder: (context, state) {
                          return state.whenOrNull(
                                remainingTime: (time, isActive) {
                                  final disabled = isActive;

                                  return CustomAdaptiveButton(
                                    width: double.infinity,
                                    onPressed: disabled
                                        ? () {}
                                        : () {
                                            context.read<CountDownBloc>().add(
                                              CountDownEvent.startCountdown(
                                                second: 60,
                                              ),
                                            );
                                            context.read<OtpBloc>().add(
                                              SendOtp(email: widget.email),
                                            );
                                          },
                                    text: disabled
                                        ? 'Gửi lại mã mới ($time)'
                                        : 'Gửi lại mã mới',
                                    backgroundColor: disabled
                                        ? BackgroundColors
                                              .backgroundButtonSecondary
                                        : null,
                                    textColor: disabled
                                        ? TextColors.textButtonDisabled
                                        : Colors.white,
                                  );
                                },
                              ) ??
                              CustomAdaptiveButton(
                                width: double.infinity,
                                onPressed: () {
                                  print("object");
                                },
                                text: 'Gửi lại mã mới',
                                textColor: Colors.white,
                              );
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onListenToTheEventWhenVerifyOtp(BuildContext context, OtpState state) {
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
    } else if (state.isSent) {
      if (context.mounted) {
        if (sl<DialogObserverBloc>().state.dialogQuantity > 0) {
          context.pop();
        }
      }
    } else if (state.isVerified) {
      if (context.mounted) {
        if (sl<DialogObserverBloc>().state.dialogQuantity > 0) {
          context.pop();
        }
        widget.onCompleted();
      }
    }
  }
}
