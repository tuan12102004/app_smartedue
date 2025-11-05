import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import '../../../../../../common/widgets/custom_adaptive_tap_effect.dart';
import '../../../../../../core/consts/app_colors.dart';
import '../components/customer_list_item.dart';
import '../components/customer_search_field.dart';


class CustomerMobile extends StatelessWidget {
  const CustomerMobile({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        automaticallyImplyLeading: false,
        visibleBottom: false,
        title: Text(
          'Khách hàng',
          style: Theme.of(context).textTheme.titleMedium!.copyWith(
            fontSize: 17.sp,
            fontWeight: FontWeight.w600,
            color: TextColors.textNavigationBarDefault,
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 16.w),
            child: CustomAdaptiveTapEffect(
              onPressed: () {},
              child: Icon(
                Icons.search,
                color: IconColors.iconNavigationBarEnabled,
                size: 22.w,
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          children: [
            CustomerSearchField(),
            ...List.generate(5, (index) {
              return CustomerListItem(
                name: 'Nguyễn Đức Long',
                phone: '0986789778',
                onTap: () {
                  context.push('/customer/customer-detail',extra: {
                    'id' : 1,
                  });
                },
              );
            },),
          ],
        ),
      ),
      floatingActionButton: GestureDetector(
        onTap: () {
          context.push('/customer/add-new-customer');
        },
        child: Container(
          height: 50.h,
          width: 50.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: BackgroundColors.backgroundButtonPrimary,
            border: Border.all(
              color: Colors.grey,
              width: 1.5,
            ),
          ),
          child: Icon(
            Icons.add,
            color: IconColors.iconButtonPrimary,
            size: 22.w,
          ),
        ),
      )
    );
  }
}
