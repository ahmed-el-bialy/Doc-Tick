import 'package:doc_tick/core/theming/app_spacing.dart';
import 'package:doc_tick/core/theming/text_styles.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class SplashLogoAndTitle extends StatelessWidget {
  const SplashLogoAndTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset('assets/images/app_icon.png', width: 72.w, height: 72.h),
        AppSpacing.horizontalSpacing(12),
        Text('Doc-tick', style: TextStyles.font30Black700Weight),
      ],
    );
  }
}
