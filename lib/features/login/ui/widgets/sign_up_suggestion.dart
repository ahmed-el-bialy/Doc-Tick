
import 'package:doc_tick/core/theming/text_styles.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class SignUpSuggestion extends StatelessWidget {
  const new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: "Don't have an account? ",
              style: TextStyles.font13GrayRegular.copyWith(color: Colors.black),
            ),
            TextSpan(
              text: "Sign Up",
              style: TextStyles.font14BlueSemiBold.copyWith(fontSize: 15.sp),
            ),
          ],
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
