
import 'package:doc_tick/core/theming/text_styles.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class TermsText extends StatelessWidget {
  const new({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          style: TextStyles.font14LightGrayRegular.copyWith(fontSize: 13.sp),
          children: [
            TextSpan(text: "By logging, you agree to our "),
            TextSpan(
              text: "Terms & Conditions",
              style: TextStyles.font13GrayRegular.copyWith(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextSpan(text: " and"),
            TextSpan(
              text: " PrivacyPolicy.",
              style: TextStyles.font13GrayRegular.copyWith(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
