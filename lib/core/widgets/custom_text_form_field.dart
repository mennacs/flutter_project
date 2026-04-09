import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo_app/core/utils/app_colors.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.hintText,
    this.controller,
    this.validator,
    this.onChanged,
    this.suffixIcon,
    required this.prefixIcon,
    required String hint,
  });

  final String hintText;
  final TextEditingController? controller;
  final Widget? suffixIcon;
  final Widget prefixIcon;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      style: TextStyle(
        color: AppColors.black,
        fontSize: 14.sp,
        fontWeight: FontWeight.w300,
      ),
      validator: validator,
      onChanged: onChanged,
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.white,
        hintText: hintText,
        hintStyle: TextStyle(
          fontWeight: FontWeight.w200,
          fontSize: 14.sp,
          color: AppColors.grey,
        ),
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        border: borderBuilder(),
        enabledBorder: borderBuilder(),
        focusedBorder: borderBuilder(color: AppColors.primaryColor),
        focusedErrorBorder: borderBuilder(color: AppColors.primaryColor),
        errorBorder: borderBuilder(color: Colors.red),
      ),
    );
  }

  InputBorder borderBuilder({Color color = AppColors.greyLight}) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(15.r),
        borderSide: BorderSide(color: color),
      );
}
