import 'package:doc_tick/core/theming/app_spacing.dart';
import 'package:doc_tick/core/theming/text_styles.dart';
import 'package:doc_tick/core/widgets/app_text_button.dart';
import 'package:doc_tick/core/widgets/app_text_form_field.dart';
import 'package:doc_tick/features/login/ui/widgets/social_auth_raw.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class LoginScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool secure = true;
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: AppSpacing.edgeSymmetric(horizontal: 18, vertical: 15),
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Form(
              key: formKey,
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
                    style: TextStyles.font15GreyRegular.copyWith(
                      fontSize: 16.sp,
                    ),
                    textAlign: TextAlign.start,
                  ),

                  AppSpacing.verticalSpacing(45),

                  AppTextFormField(hintText: "Email Address"),

                  AppSpacing.verticalSpacing(30),

                  AppTextFormField(
                    hintText: "Password",
                    suffixIcon: IconButton(
                      padding: AppSpacing.edgeSymmetric(horizontal: 10),
                      onPressed: () {
                        secure = !secure;
                        setState(() {
                          secure;
                        });
                      },
                      icon: Icon(
                        secure == true
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        size: 22.sp,
                      ),
                    ),

                    isObscureText: secure,
                  ),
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
                      onPressed: () {},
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
                  Center(
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style: TextStyles.font13LightGreyRegular,
                        children: [
                          TextSpan(text: "By logging, you agree to our "),
                          TextSpan(
                            text: "Terms & Conditions",
                            style: TextStyles.font13BlackRegular.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(text: " and"),
                          TextSpan(
                            text: " PrivacyPolicy.",
                            style: TextStyles.font13BlackRegular.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  AppSpacing.verticalSpacing(20),
                  Center(
                    child: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: "Don't have an account? ",
                            style: TextStyles.font13BlackRegular,
                          ),
                          TextSpan(
                            text: "Sign Up",
                            style: TextStyles.font15MainBlueSemiBold,
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
