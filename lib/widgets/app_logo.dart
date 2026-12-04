import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';

// The app name shown as the app bar title on the Home tab: a bold blue
// "facecard" text. The other tabs show their own name instead.

class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      AppStrings.appName,
      style: TextStyle(
        color: AppColors.facebookBlue,
        fontSize: 30.sp,
        fontWeight: FontWeight.w900,
        letterSpacing: -1.5,
      ),
    );
  }
}
