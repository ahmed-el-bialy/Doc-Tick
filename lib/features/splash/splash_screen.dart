import 'dart:async';

import 'package:doc_tick/core/helpers/extensions/routing_extension.dart';
import 'package:doc_tick/core/routing/route_names.dart';
import 'package:doc_tick/core/theming/app_colors.dart';
import 'package:doc_tick/features/splash/widgets/splash_view_body.dart';
import 'package:material_ui/material_ui.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startNavigationTimer();
  }

  void _startNavigationTimer() {
    _timer = Timer(const Duration(seconds: 3), () {
      if (!mounted) return;
      context.pushReplacementNamed(RouteNames.onBoardingScreen);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: const SafeArea(child: SplashViewBody()),
    );
  }
}
