import 'package:app_smartedu_3220/common/widgets/custom_appbar.dart';
import 'package:app_smartedu_3220/core/consts/app_colors.dart';
import 'package:app_smartedu_3220/core/utils/util_methods.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AboutUsMobile extends StatelessWidget {
  const AboutUsMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar(
        title: Text(
          'Giới thiệu',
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
          child: Html(
            data:
                "<p><img alt=\"\" src=\"https://www.hoasen.edu.vn/dbclkt/wp-content/uploads/sites/19/2022/12/best-about-us-pages.jpg\" style=\"height:230px; width:330px\" /></p>\r\n\r\n<p><strong>Ứng dụng To&aacute;n học</strong> l&agrave; nền tảng học tập trực tuyến gi&uacute;p bạn tiếp cận kiến thức to&aacute;n một c&aacute;ch dễ d&agrave;ng v&agrave; hiệu quả. Với hệ thống <strong>video b&agrave;i giảng sinh động</strong> kết hợp c&ugrave;ng <strong>phần l&yacute; thuyết chi tiết</strong>, người học c&oacute; thể nắm bắt kiến thức mới một c&aacute;ch trực quan. Sau mỗi b&agrave;i học, ứng dụng cung cấp <strong>b&agrave;i tập thực h&agrave;nh</strong> đa dạng để củng cố kiến thức, bao gồm cả <strong>tự luận</strong> v&agrave; <strong>trắc nghiệm</strong>. Nhờ đ&oacute;, bạn c&oacute; thể vừa r&egrave;n luyện kỹ năng giải to&aacute;n, vừa kiểm tra mức độ hiểu b&agrave;i của m&igrave;nh. Đ&acirc;y l&agrave; c&ocirc;ng cụ hỗ trợ đắc lực cho học sinh, sinh vi&ecirc;n v&agrave; cả gi&aacute;o vi&ecirc;n trong việc học v&agrave; giảng dạy to&aacute;n học.</p>",
            onLinkTap: (url, attributes, element) async {
              if (url != null) {
                await openLink(context: context, link: url);
              }
            },
            style: {
              "p": Style(
                fontSize: FontSize(16.sp),
                color: TextColors.textDefaultPrimary,
                fontWeight: FontWeight.w400,
              ),
            },
          ),
        ),
      ),
    );
  }
}
