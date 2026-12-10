import 'package:doc_tick/core/di/dependency_injection.dart';
import 'package:doc_tick/core/routing/route_names.dart';
import 'package:doc_tick/features/login/logic/login_cubit.dart';
import 'package:doc_tick/features/login/ui/login_screen.dart';
import 'package:doc_tick/features/onboarding/ui/onboarding_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class AppRouter {
  Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteNames.onBoardingScreen:
        return MaterialPageRoute(builder: (_) => const OnBoardingScreen());
      case RouteNames.loginScreen:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(
            create: (context) => getIt<LoginCubit>(),
            child: const LoginScreen(),
          ),
        );
      case RouteNames.homeScreen:
        return MaterialPageRoute(builder: (_) => const OnBoardingScreen());

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text("Page not found"))),
        );
    }
  }
}
