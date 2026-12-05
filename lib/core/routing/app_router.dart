import 'package:doc_tick/core/routing/route_names.dart';
import 'package:doc_tick/features/login/ui/login_screen.dart';
import 'package:doc_tick/features/onboarding/ui/onboarding_screen.dart';
import 'package:doc_tick/features/splash/splash_screen.dart';
import 'package:material_ui/material_ui.dart';

class AppRouter {
  Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteNames.splashScreen:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case RouteNames.onBoardingScreen:
        return MaterialPageRoute(builder: (_) => const OnBoardingScreen());
      case RouteNames.loginScreen:
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text("Page not found"))),
        );
    }
  }
}
