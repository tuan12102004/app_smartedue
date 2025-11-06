import 'package:app_smartedu_3220/common/blocs/select/select_bloc.dart';
import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/consts/app_images.dart';
import 'package:app_smartedu_3220/core/di/service_locator.dart';
import 'package:app_smartedu_3220/features/order/presentation/pages/new_order/components/step1_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NewOrderStep1Mobile extends StatefulWidget {
  const NewOrderStep1Mobile({super.key});

  @override
  State<NewOrderStep1Mobile> createState() => _NewOrderStep1MobileState();
}

class _NewOrderStep1MobileState extends State<NewOrderStep1Mobile> {
  final SelectBloc<int> _genderBloc = sl<SelectBloc<int>>();
  final SelectBloc<int> _cityBloc = sl<SelectBloc<int>>();
  final SelectBloc<int> _wardBloc = sl<SelectBloc<int>>();
  final SelectBloc<int> _areaBloc = sl<SelectBloc<int>>();
  final SelectBloc<int> _codeBloc = sl<SelectBloc<int>>();

  final _formKey = GlobalKey<FormState>();
  final _fullNameCon = TextEditingController();
  final _birthDayCon = TextEditingController();
  final _phoneCon = TextEditingController();
  final _emailCon = TextEditingController();
  final _customerTypeCon = TextEditingController();
  final _schoolNameCon = TextEditingController();
  final _positionCon = TextEditingController();
  final _requestCon = TextEditingController();
  final _noteCon = TextEditingController();

  @override
  void dispose() {
    _genderBloc.close();
    _cityBloc.close();
    _wardBloc.close();
    _areaBloc.close();
    _codeBloc.close();
    _fullNameCon.dispose();
    _birthDayCon.dispose();
    _phoneCon.dispose();
    _emailCon.dispose();
    _customerTypeCon.dispose();
    _schoolNameCon.dispose();
    _positionCon.dispose();
    _requestCon.dispose();
    _noteCon.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (context) => _genderBloc)],
      child: Scaffold(
        appBar: CustomAppbar(
          title: Text(
            'Đơn hàng mới',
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
            child: Column(
              spacing: 20.h,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  spacing: 20.w,
                  children: [
                    Expanded(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: BackgroundColors.backgroundBrandPrimary,
                          borderRadius: BorderRadius.all(Radius.circular(8.r)),
                        ),
                        child: SizedBox(height: 6.h),
                      ),
                    ),
                    Expanded(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: BackgroundColors.backgroundBrandTertiary,
                          borderRadius: BorderRadius.all(Radius.circular(8.r)),
                        ),
                        child: SizedBox(height: 6.h),
                      ),
                    ),
                  ],
                ),
                Text(
                  "Thông tin khách hàng",
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    fontSize: 15.sp,
                    color: TextColors.textDefaultPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                Center(
                  child: Stack(
                    children: [
                      CircleAvatar(
                        radius: 50.r,
                        backgroundImage: AssetImage(AppImages.placeholderImg),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: GestureDetector(
                          onTap: () {},
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: BackgroundColors.backgroundButtonPrimary,
                              borderRadius: BorderRadius.all(
                                Radius.circular(20.r),
                              ),
                            ),
                            child: Padding(
                              padding: EdgeInsets.all(4.w),
                              child: Icon(
                                Icons.edit,
                                size: 20.w,
                                color: IconColors.iconButtonPrimary,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Step1Form(
                  genderBloc: _genderBloc,
                  cityBloc: _cityBloc,
                  wardBloc: _wardBloc,
                  areaBloc: _areaBloc,
                  codeBloc: _codeBloc,
                  formKey: _formKey,
                  fullNameCon: _fullNameCon,
                  birthDayCon: _birthDayCon,
                  phoneCon: _phoneCon,
                  emailCon: _emailCon,
                  customerTypeCon: _customerTypeCon,
                  schoolNameCon: _schoolNameCon,
                  positionCon: _positionCon,
                  requestCon: _requestCon,
                  noteCon: _noteCon,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
