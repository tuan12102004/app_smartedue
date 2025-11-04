import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../components/appbar_customer_detail.dart';
import '../components/customer_avatar.dart';
import '../widget/user_info_field.dart';

class CustomerDetailMobile extends StatelessWidget {
  const CustomerDetailMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppbarCustomerDetail(),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(left: 16.w, right: 16.w),
          child: ListView(
            children: [
              const CustomerAvatar(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  UserInfoField(label: 'Họ và tên', value: 'Nguyễn Thanh Thành'),
                  UserInfoField(
                    label: 'Giới tính',
                    value: 'Nam',
                    isTwoColumn: true,
                    secondLabel: 'Ngày sinh',
                    secondValue: '19/03/2004',
                  ),
                  UserInfoField(label: 'Email', value: 'abc@email.com'),
                  UserInfoField(label: 'Số điện thoại', value: '098787783'),
                  UserInfoField(label: 'Loại khách hàng', value: 'VIP'),
                  Divider(
                    thickness: 0.5,
                    color: BorderColors.borderSeparatorNonOpaque,
                    height: 0.5.h,
                  ),
                  SizedBox(height: 16.h,),
                  UserInfoField(label: 'Thành phố', value: 'Hồ Chí Minh'),
                  UserInfoField(
                    label: 'Phường',
                    value: '8',
                    isTwoColumn: true,
                    secondLabel: 'Khu vực',
                    secondValue: 'Tân Định',
                  ),
                  UserInfoField(label: 'Mã đơn vị', value: '098'),
                  UserInfoField(label: 'Tên trường', value: 'Hiệu trưởng'),
                  Divider(
                    thickness: 0.5,
                    color: BorderColors.borderSeparatorNonOpaque,
                    height: 0.5.h,
                  ),
                  SizedBox(height: 16.h,),
                  UserInfoField(
                    label: 'Yêu cầu khách hàng',
                    value:
                    'Quan tâm tới EduPro, đặc biệt các tính năng liên quan điểm số và liên hệ phụ huynh.',
                  ),
                  UserInfoField(
                    label: 'Ghi chú khách hàng',
                    value: 'Yêu cầu demo sớm nhất có thể',
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
