import 'package:doc_tick/features/splash/widgets/splash_logo_and_title.dart';
import 'package:material_ui/material_ui.dart';

class SplashViewBody extends StatelessWidget {
  const SplashViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      alignment: Alignment.center,
      children: [
        Image.asset(
          'assets/images/splash_background.png',
          width: double.infinity,
          fit: BoxFit.contain,
        ),
        const SplashLogoAndTitle(),
      ],
    );
  }
}
