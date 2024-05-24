import 'package:flutter/material.dart';
import 'package:third_eye/src/controllers/auth/auth_controller.dart';
import 'package:third_eye/src/controllers/data/data_controller.dart';
import 'package:third_eye/src/pages/setter/home/entries/entries_view.dart';
import 'package:third_eye/src/pages/setter/home/list/list_view.dart';
import 'package:third_eye/src/pages/setter/login/login_view.dart';
import 'package:third_eye/src/widgets/loading_screen.dart';

class Setter extends StatefulWidget {
  const Setter({
    super.key,
    required this.authController,
    required this.dataController,
  });

  static const routeName = '/check';

  final AuthController authController;
  final DataController dataController;

  @override
  State<Setter> createState() => _SetterState();
}

class _SetterState extends State<Setter> {
  @override
  void initState() {
    widget.authController.addListener(() {
      setState(() {});
    });
    widget.dataController.addListener(() {
      setState(() {});
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // * Wait for the database to initialize
    if (widget.authController.loggedIn == true &&
        widget.authController.user == null) {
      return const LoadingScreen();
    }

    // * Check if user is logged in
    if (widget.authController.loggedIn == false) {
      return LoginView(authController: widget.authController);
    } else {
      return ListsView(
        dataController: widget.dataController,
      );
    }
  }
}
