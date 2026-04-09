import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo_app/core/helper/custom_navigator.dart';
import 'package:todo_app/core/utils/app_assets.dart';
import 'package:todo_app/core/utils/app_colors.dart';
import 'package:todo_app/core/utils/app_text_styles.dart';
import 'package:todo_app/core/widgets/custom_btn.dart';
import 'package:todo_app/core/widgets/custom_svg_wrapper.dart';
import 'package:todo_app/features/auth/views/login_screen.dart';

class LetsStartView extends StatelessWidget {
  const LetsStartView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 22.0.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CustomSvgWrapper(
                  svgPath: AppAssets.onboarding,
                  height: 342.862548828125.h,
                  width: 301.70001220703125.w,
                ),
                Text(
                  'Welcome To\nDo It !',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24.sp,
                    color: AppColors.black,
                    fontWeight: AppFontWeight.regular,
                  ),
                ),
                Text(
                  "Ready to conquer your tasks? Let's Do It together.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: AppColors.grey,
                    fontWeight: AppFontWeight.medium,
                  ),
                ),
                CustomBtn(
                  text: "Let's Start",
                  onPressed: () => CustomNavigator.goTo(
                    context,
                    LoginView(),
                    type: NavigationType.pushAndRemoveUntil,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
