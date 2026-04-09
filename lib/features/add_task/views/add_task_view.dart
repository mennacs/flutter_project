import 'dart:io';

import 'package:todo_app/core/widgets/custom_text_form_field.dart';
import 'package:todo_app/core/widgets/image_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo_app/core/network/api_helper.dart';
import 'package:todo_app/core/utils/app_assets.dart';
import 'package:todo_app/core/utils/app_colors.dart';
import 'package:todo_app/core/widgets/custom_btn.dart';
// import 'package:todo_app/core/widgets/custom_text_form_field.dart';

class AddTaskView extends StatefulWidget {
  const AddTaskView({super.key});

  @override
  State<AddTaskView> createState() => _AddTaskViewState();
}

class _AddTaskViewState extends State<AddTaskView> {
  final title = TextEditingController();
  final desc = TextEditingController();
  final formKey = GlobalKey<FormState>();
  String? imagePath;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: AppColors.scaffoldBackground,
        title: Text('Add Task'),
      ),
      body: SingleChildScrollView(
        padding: REdgeInsets.symmetric(horizontal: 20),
        child: Center(
          child: Form(
            key: formKey,
            child: Column(
              children: [
                SizedBox(height: 45.h),
                ClipRRect(
                  borderRadius: BorderRadius.circular(20.r),
                  child: ImageManager(
                    unselectedImageBuilder: Image.asset(
                      AppAssets.flag,
                      height: 207.h,
                      width: 260.w,
                      fit: BoxFit.cover,
                    ),
                    // networkImageBuilder: Image.network('https://res.cloudinary.com/dot3oekpp/image/upload/v1775208484/todos/iboc1rtvuxfmwmpc1q45.jpg',
                    //   height: 207.h,
                    //   width: 260.w,
                    //   fit: BoxFit.cover,
                    // ),
                    selectedImageBuilder: (String path) {
                      imagePath = path;
                      return Image.file(
                        File(path),
                        height: 207.h,
                        width: 260.w,
                        fit: BoxFit.cover,
                      );
                    },
                  ),
                ),

                SizedBox(height: 30.h),
                CustomTextFormField(
                  controller: title,
                  hint: 'Title',
                  validator: (String? value) {
                    if (value == null || value.isEmpty == true) {
                      return 'This field is required';
                    }
                    return null;
                  },
                  hintText: '',
                  prefixIcon: Icon(Icons.title, color: AppColors.hint),
                ),
                SizedBox(height: 15.h),
                CustomTextFormField(
                  controller: desc,
                  hint: 'Description',
                  hintText: '',
                  prefixIcon: Icon(Icons.description, color: AppColors.hint),
                ),
                SizedBox(height: 15.h),
                CustomBtn(text: 'Add Task', onPressed: onAddTaskPressed),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> onAddTaskPressed() async {
    if (formKey.currentState?.validate() == true) {
      var result = await APIHelper.addTask(
        title: title.text,
        description: desc.text,
        imagePath: imagePath,
      );
      result.fold(
        (errorMsg) => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMsg, style: TextStyle(color: AppColors.white)),
            backgroundColor: AppColors.error,
          ),
        ),
        (successMsg) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                successMsg,
                style: TextStyle(color: AppColors.white),
              ),
              backgroundColor: AppColors.primaryColor,
            ),
          );
          Navigator.pop(context);
        },
      );
    }
  }
}
