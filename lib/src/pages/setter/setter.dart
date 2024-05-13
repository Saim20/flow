import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:upturn_linker/src/controllers/auth_controller.dart';
import 'package:upturn_linker/src/controllers/data_controller.dart';
import 'package:upturn_linker/src/pages/setter/home/home_view.dart';
import 'package:upturn_linker/src/pages/setter/login/login_view.dart';
import 'package:upturn_linker/src/widgets/loading_screen.dart';

class Setter extends StatefulWidget {
  const Setter({
    super.key,
    required this.authController,
    required this.dataController,
  });

  static const routeName = '/';

  final AuthController authController;
  final DataController dataController;

  @override
  State<Setter> createState() => _SetterState();
}

class _SetterState extends State<Setter> {
  @override
  void initState() {
    widget.dataController.initDatabase();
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
    // * Add listener for user auth once the database is initialized
    if (widget.dataController.dbInitialized == true) {
      widget.authController.registerAuthListener();
    }
    // * Wait for the database to initialize
    if (widget.dataController.dbInitialized == false ||
        (widget.authController.loggedIn == true &&
            widget.authController.user == null)) {
      return const LoadingScreen();
    }

    // * Check if user is logged in
    if (widget.authController.loggedIn == false) {
      return LoginView(authController: widget.authController);
    } else {
      return HomeView(
        authController: widget.authController,
        dataController: widget.dataController,
      );
    }
  }
}
