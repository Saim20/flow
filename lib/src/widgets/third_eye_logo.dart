import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ThirdEyeLogo extends StatelessWidget {
  const ThirdEyeLogo({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      'assets/images/third_eye.svg',
      width: 200,
    );
  }
}