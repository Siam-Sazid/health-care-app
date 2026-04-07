import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'core/routes/app_router.dart';
import 'core/routes/route_names.dart';
import 'core/utils/app_colors.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return GetMaterialApp(
          title: 'HealthCare App',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            fontFamily: 'Helvetica',
            primaryColor: AppColors.primary,
            scaffoldBackgroundColor: AppColors.background,
            textTheme: const TextTheme(
              displayLarge: TextStyle(fontWeight: FontWeight.w400),
              displayMedium: TextStyle(fontWeight: FontWeight.w400),
              displaySmall: TextStyle(fontWeight: FontWeight.w400),
              headlineLarge: TextStyle(fontWeight: FontWeight.w400),
              headlineMedium: TextStyle(fontWeight: FontWeight.w400),
              headlineSmall: TextStyle(fontWeight: FontWeight.w400),
              titleLarge: TextStyle(fontWeight: FontWeight.w400),
              titleMedium: TextStyle(fontWeight: FontWeight.w400),
              titleSmall: TextStyle(fontWeight: FontWeight.w400),
              bodyLarge: TextStyle(fontWeight: FontWeight.w400),
              bodyMedium: TextStyle(fontWeight: FontWeight.w400),
              bodySmall: TextStyle(fontWeight: FontWeight.w400),
              labelLarge: TextStyle(fontWeight: FontWeight.w400),
              labelMedium: TextStyle(fontWeight: FontWeight.w400),
              labelSmall: TextStyle(fontWeight: FontWeight.w400),
            ),
            appBarTheme: AppBarTheme(
              backgroundColor: Colors.white,
              elevation: 0,
              iconTheme: const IconThemeData(color: Colors.black87),
              titleTextStyle: TextStyle(
                fontFamily: 'Helvetica',
                color: Colors.black87,
                fontSize: 18,
              ),
            ),
          ),
          defaultTransition: Transition.rightToLeft,
          transitionDuration: const Duration(milliseconds: 250),
          initialRoute: RouteNames.splash,
          getPages: AppRouter.routes,
        );
      },
    );
  }
}
