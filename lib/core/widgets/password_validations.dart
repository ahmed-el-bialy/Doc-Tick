import 'package:doc_tick/core/theming/app_colors.dart';
import 'package:doc_tick/core/theming/app_spacing.dart';
import 'package:doc_tick/core/theming/text_styles.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class PasswordValidations extends StatelessWidget {
  final bool hasLowerCase;
  final bool hasUpperCase;
  final bool hasSpecialCharacter;
  final bool hasNumber;
  final bool hasMinLength;

  const new({
    super.key,
    required this.hasLowerCase,
    required this.hasUpperCase,
    required this.hasSpecialCharacter,
    required this.hasNumber,
    required this.hasMinLength,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildValidationRow('At least 1 lowercase letter', hasLowerCase),
        AppSpacing.verticalSpacing(4),
        _buildValidationRow('At least 1 uppercase letter', hasUpperCase),
        AppSpacing.verticalSpacing(4),
        _buildValidationRow(
          'At least 1 special character',
          hasSpecialCharacter,
        ),
        AppSpacing.verticalSpacing(4),
        _buildValidationRow('At least 1 number', hasNumber),
        AppSpacing.verticalSpacing(4),
        _buildValidationRow('At least 8 characters long', hasMinLength),
      ],
    );
  }

  Widget _buildValidationRow(String text, bool hasValidated) {
    return Row(
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 16.w,
          height: 16.w,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: hasValidated ? AppColors.mainBlue : Colors.transparent,
            border: Border.all(
              color: hasValidated ? AppColors.mainBlue : AppColors.grey,
              width: 1.5,
            ),
          ),
          child: hasValidated
              ? Icon(Icons.check, size: 11.sp, color: AppColors.white)
              : null,
        ),
        AppSpacing.horizontalSpacing(8),
        Text(
          text,
          style: hasValidated
              ? TextStyles.font13MainBlueRegular
              : TextStyles.font13BlackRegular.copyWith(color: AppColors.grey),
        ),
      ],
    );
  }
}
