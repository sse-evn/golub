import 'package:golub/src/core/theme/resources.dart';
import 'package:flutter/material.dart';

Widget titleTextField(String text) => Text(text,
    style: AppTextStyles.fs13w500.copyWith(
        color: AppColors.baseDay700, 
        letterSpacing: 0
      )
    );

Widget title(String text) => Text(
  text, 
  style: AppTextStyles.fs28w700.copyWith(
    // letterSpacing: 0
  )
);

Widget subTitle(String text) => Text(text,
    style: AppTextStyles.fs14w400
        .copyWith(color: AppColors.baseDay700, letterSpacing: -0.08));


