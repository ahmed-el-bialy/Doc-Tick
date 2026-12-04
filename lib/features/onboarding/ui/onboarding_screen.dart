import 'package:doc_tick/core/theming/app_spacing.dart';
import 'package:doc_tick/core/theming/text_styles.dart';
import 'package:doc_tick/features/onboarding/ui/widgets/app_logo_and_name.dart';
import 'package:doc_tick/features/onboarding/ui/widgets/doctor_image_and_text.dart';
import 'package:material_ui/material_ui.dart';

class OnBoardingScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Padding(
            padding: AppSpacing.edgeOnly(top: 30, bottom: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                AppLogoAndName(),
                AppSpacing.verticalSpacing(30),
                DoctorImageAndText(),
                AppSpacing.verticalSpacing(10),
                Padding(
                  padding: AppSpacing.edgeSymmetric(horizontal: 11),
                  child: Text(
                    "Manage and schedule all of your medical appointments easily with Doc-Tick to get a new experience.",
                    style: TextStyles.font13BlackRegular,
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
