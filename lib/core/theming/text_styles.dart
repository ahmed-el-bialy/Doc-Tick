import 'package:doc_tick/core/theming/app_colors.dart';
import 'package:doc_tick/core/theming/text_weights.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class TextStyles {
  static TextStyle font24BlackBold = TextStyle(
    fontSize: 24.sp,
    fontWeight: TextWeights.bold,
    color: Colors.black,
  );

  static TextStyle font14GreyRegular = TextStyle(
    fontSize: 14.sp,
    fontWeight: TextWeights.regular,
    color: AppColors.grey,
  );

  static TextStyle font35MainBlueBold = TextStyle(
    fontSize: 35.sp,
    fontWeight: TextWeights.bold,
    color: AppColors.mainBlue,
  );
}
