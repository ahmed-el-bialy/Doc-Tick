import 'package:doc_tick/core/theming/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class SocialAuthRow extends StatelessWidget {
  const SocialAuthRow({super.key});

  @override
  Widget build(BuildContext context) {

    final ButtonStyle circleButtonStyle = ElevatedButton.styleFrom(
      shape: const CircleBorder(),
      fixedSize: Size(50.w, 50.w),
      padding: EdgeInsets.zero,
      backgroundColor: AppColors.lighterGrey,
      elevation: 0.1,
    );

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        ElevatedButton(
          style: circleButtonStyle,
          onPressed: () {},
          child: Image.asset(
            "assets/images/google_logo.png",
            height: 22.w,
            width: 22.w,
          ),
        ),
        ElevatedButton(
          style: circleButtonStyle,
          onPressed: () {},
          child: Image.asset(
            "assets/images/facebook_logo.png",
            height: 22.w,
            width: 22.w,
          ),
        ),
        ElevatedButton(
          style: circleButtonStyle,
          onPressed: () {},
          child: Image.asset(
            "assets/images/apple_logo.png",
            height: 22.w,
            width: 22.w,
          ),
        ),
      ],
    );
  }
}