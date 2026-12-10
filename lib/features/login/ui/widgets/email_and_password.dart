import 'package:doc_tick/core/helpers/app_regex.dart';
import 'package:doc_tick/core/helpers/validators.dart';
import 'package:doc_tick/core/theming/app_spacing.dart';
import 'package:doc_tick/core/widgets/app_text_form_field.dart';
import 'package:doc_tick/core/widgets/password_validations.dart';
import 'package:doc_tick/features/login/logic/login_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class EmailAndPassword extends StatefulWidget {
  const EmailAndPassword({super.key});

  @override
  State<EmailAndPassword> createState() => _EmailAndPasswordState();
}

class _EmailAndPasswordState extends State<EmailAndPassword> {
  bool secure = true;
  late TextEditingController passwordController;

  @override
  void initState() {
    super.initState();
    passwordController = context.read<LoginCubit>().passwordController;
  }

  @override
  Widget build(BuildContext context) {
    final loginCubit = context.read<LoginCubit>();

    return Form(
      key: loginCubit.formKey,
      child: Column(
        children: [
          AppTextFormField(
            hintText: "Email Address",
            controller: loginCubit.emailController,
            validator: Validators.validateEmail,
          ),
          AppSpacing.verticalSpacing(30),
          AppTextFormField(
            hintText: "Password",
            controller: passwordController,
            validator: Validators.validatePassword,
            isObscureText: secure,
            suffixIcon: IconButton(
              padding: AppSpacing.edgeSymmetric(horizontal: 10),
              onPressed: () {
                setState(() {
                  secure = !secure;
                });
              },
              icon: Icon(
                secure
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                size: 22.sp,
              ),
            ),
          ),
          AppSpacing.verticalSpacing(5),

          ValueListenableBuilder<TextEditingValue>(
            valueListenable: passwordController,
            builder: (context, value, _) {
              final text = value.text;
              return PasswordValidations(
                hasMinLength: AppRegex.hasMinLength(text),
                hasUpperCase: AppRegex.hasUpperCase(text),
                hasLowerCase: AppRegex.hasLowerCase(text),
                hasNumber: AppRegex.hasNumber(text),
                hasSpecialCharacter: AppRegex.hasSpecialCharacter(text),
              );
            },
          ),
        ],
      ),
    );
  }
}
