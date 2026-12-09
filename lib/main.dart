import 'package:doc_tick/core/di/dependency_injection.dart';
import 'package:doc_tick/core/routing/app_router.dart';
import 'package:doc_tick/core/routing/route_names.dart';
import 'package:doc_tick/core/theming/app_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  setupGetIt();
  runApp(DocTick(appRouter: AppRouter()));
}


class DocTick extends StatelessWidget {
  final AppRouter appRouter;

  const new({super.key, required this.appRouter});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp(
          title: 'Doc-Tick',
          theme: ThemeData(
            dividerColor: AppColors.lightGrey,
            primaryColor: AppColors.mainBlue,
            scaffoldBackgroundColor: Colors.white,
            useMaterial3: true,
          ),
          debugShowCheckedModeBanner: false,
          initialRoute: RouteNames.onBoardingScreen,
          onGenerateRoute: appRouter.generateRoute,
        );
      },
    );
  }
}