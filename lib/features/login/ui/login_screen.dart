import 'package:doc_tick/core/theming/app_spacing.dart';
import 'package:doc_tick/core/theming/text_styles.dart';
import 'package:doc_tick/core/widgets/app_text_button.dart';
import 'package:doc_tick/core/widgets/app_text_form_field.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class LoginScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.edgeSymmetric(horizontal: 18, vertical: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Welcome Back",
                style: TextStyles.font35MainBlueBold.copyWith(fontSize: 30.sp),
                textAlign: TextAlign.start,
              ),
              AppSpacing.verticalSpacing(8),
              Text(
                "We're excited to have you back, can't wait to see what you've been up to since you last logged in.",
                style: TextStyles.font15GreyRegular.copyWith(fontSize: 16.sp),
                textAlign: TextAlign.start,
              ),

              AppSpacing.verticalSpacing(30),

              AppTextFormField(hintText: "Email Address"),

              AppSpacing.verticalSpacing(30),

              AppTextFormField(hintText: "Password"),

              AppSpacing.verticalSpacing(30),

              Center(
                child: AppTextButton(buttonText: "Login", onPressed: () {}),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
