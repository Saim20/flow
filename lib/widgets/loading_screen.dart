import 'package:flow/helpers/responsiveness.dart';
import 'package:flutter/material.dart';

class LoadingScreen extends StatelessWidget {
  const LoadingScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(builder: (context, constraints) {
        return Image(
          image: AssetImage(
            isWideScreen(context)?
            'assets/images/loading_wide.png':
            'assets/images/loading.png',
          ),
          fit: BoxFit.cover,
          width: constraints.maxWidth,
          height: constraints.maxHeight,
        );
      }),
    );
  }
}
