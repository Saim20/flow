import 'package:flutter/material.dart';

class LogoWhite extends StatelessWidget {
  const LogoWhite({super.key});

  @override
  Widget build(BuildContext context) {
    return const Image(
      image: AssetImage(
        'assets/images/logo_white.png',
      ),
      width: 180,
    );
  }
}
