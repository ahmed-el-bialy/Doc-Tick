import 'package:doc_tick/core/theming/text_styles.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';

class DoctorImageAndText extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(child: SvgPicture.asset("assets/svgs/background_logo.svg")),
        Container(
          foregroundDecoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.white.withValues(alpha: .01),
                Colors.white.withValues(alpha: .4),
                Colors.white.withValues(alpha: .9),
                Colors.white,
              ],
              begin: AlignmentGeometry.center,
              end: AlignmentGeometry.bottomCenter,
            ),
          ),
          child: Image.asset("assets/images/doctor_image.png"),
        ),

        Positioned(
          bottom: 5,
          left: 50,
          right: 50,
          child: Text(
            "Best Doctor Appointment App",
            style: TextStyles.font32BlueBold.copyWith(
              fontSize: 35.sp,
              height: 1.4,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        Text(""),
      ],
    );
  }
}
