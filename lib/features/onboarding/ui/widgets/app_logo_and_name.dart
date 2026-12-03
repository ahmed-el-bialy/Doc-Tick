import 'package:doc_tick/core/theming/app_spacing.dart';
import 'package:doc_tick/core/theming/text_styles.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

class AppLogoAndName extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset("assets/svgs/logo.svg"),
        AppSpacing.horizontalSpacing(4),
        Text(
          "Doc-tick",
          style: TextStyles.font24BlackBold
        ),
      ],
    );
  }
}
