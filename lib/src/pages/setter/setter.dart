import 'package:flutter/material.dart';
import 'package:upturn_linker/src/controllers/auth_controller.dart';
import 'package:upturn_linker/src/pages/setter/login/login_view.dart';

class Setter extends StatefulWidget {
  Setter({
    super.key,
    required this.authController,
  });

  static const routeName = '/';

  AuthController authController;

  @override
  State<Setter> createState() => _SetterState();
}

class _SetterState extends State<Setter> {
  @override
  void initState() {
    widget.authController.addListener(() {
      setState(() {});
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.authController.user == null) {
      return LoginView(authController: widget.authController);
    }
    return Scaffold(body: const CircularProgressIndicator());
  }
}
