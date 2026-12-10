import 'package:doc_tick/core/theming/app_spacing.dart';
import 'package:doc_tick/core/theming/text_styles.dart';
import 'package:doc_tick/core/widgets/app_text_button.dart';
import 'package:doc_tick/features/login/logic/login_cubit.dart';
import 'package:doc_tick/features/login/ui/widgets/email_and_password.dart';
import 'package:doc_tick/features/login/ui/widgets/sign_up_suggestion.dart';
import 'package:doc_tick/features/login/ui/widgets/social_auth_raw.dart';
import 'package:doc_tick/features/login/ui/widgets/terms_text.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class LoginScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool secure = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.edgeSymmetric(horizontal: 18, vertical: 15),
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppSpacing.verticalSpacing(25),
                Text(
                  "Welcome Back",
                  style: TextStyles.font35MainBlueBold.copyWith(
                    fontSize: 30.sp,
                  ),
                  textAlign: TextAlign.start,
                ),
                AppSpacing.verticalSpacing(10),
                Text(
                  "We're excited to have you back, can't wait to see what you've been up to since you last logged in.",
                  style: TextStyles.font15GreyRegular.copyWith(fontSize: 16.sp),
                  textAlign: TextAlign.start,
                ),

                AppSpacing.verticalSpacing(45),

                EmailAndPassword(),
                AppSpacing.verticalSpacing(15),

                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: Text(
                    "Forget password?",
                    style: TextStyles.font13MainBlueRegular,
                  ),
                ),
                AppSpacing.verticalSpacing(30),

                Center(
                  child: AppTextButton(
                    buttonText: "Login",
                    buttonWidth: 327.w,
                    borderRadius: 16.r,
                    onPressed: () {
                      context.read<LoginCubit>().validateThenDoLogin();
                    },
                  ),
                ),
                AppSpacing.verticalSpacing(45),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Expanded(child: Divider(thickness: 1, endIndent: 0)),
                    Padding(
                      padding: AppSpacing.edgeSymmetric(horizontal: 8.0),
                      child: Text(
                        "Or Login with",
                        style: TextStyles.font14DarkGreyRegular,
                      ),
                    ),
                    Expanded(child: Divider(thickness: 1, indent: 0)),
                  ],
                ),

                AppSpacing.verticalSpacing(30),

                SocialAuthRow(),
                AppSpacing.verticalSpacing(30),
                TermsText(),
                AppSpacing.verticalSpacing(20),
                SignUpSuggestion(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
