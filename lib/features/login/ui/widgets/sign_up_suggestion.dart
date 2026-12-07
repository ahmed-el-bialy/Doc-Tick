
import 'package:doc_tick/core/theming/text_styles.dart';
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
    );
  }
}
