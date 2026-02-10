import 'package:app_smartedu_3220/config/routers/app_routers.dart';
import 'package:app_smartedu_3220/config/theme/app_themes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:responsive_framework/responsive_framework.dart';

class SmartEduApp extends StatelessWidget {
  const SmartEduApp({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final designSize = constraints.maxWidth >= 600
            ? const Size(834, 1210)
            : const Size(393, 852);

        return ScreenUtilInit(
          designSize: designSize,
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, child) {
            return MaterialApp.router(
              // theme: ThemeData(platform: TargetPlatform.iOS),
              theme: AppThemes.lightTheme,
              routerConfig: AppRouters.routers,
              debugShowCheckedModeBanner: false,
              title: 'Mariana App',
              locale: const Locale('vi'),
              builder: (context, widget) => ResponsiveBreakpoints.builder(
                child: widget!,
                breakpoints: [
                  const Breakpoint(start: 0, end: 450, name: MOBILE),
                  const Breakpoint(start: 451, end: 800, name: TABLET),
                  const Breakpoint(start: 801, end: 1920, name: DESKTOP),
                  const Breakpoint(
                    start: 1921,
                    end: double.infinity,
                    name: '4K',
                  ),
                ],
              ),
            );
          },
          child: const Scaffold(),
        );
      },
    );
  }
}
