import 'package:flutter/material.dart';
import 'package:third_eye/pages/company_selection_view.dart';
import 'package:third_eye/services/auth_controller.dart';
import 'package:third_eye/pages/home_view.dart';
import 'package:third_eye/pages/login_view.dart';

import 'package:third_eye/widgets/loading_screen.dart';

class Setter extends StatefulWidget {
  const Setter({
    super.key,
  });

  static const routeName = '/';

  @override
  State<Setter> createState() => _SetterState();
}

class _SetterState extends State<Setter> {
  @override
  void initState() {
    authController.addListener(() {
      if (mounted) {
        setState(() {});
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // return const CreateTaskView();
    // * Loading state
    if (authController.loggedIn == true && authController.user == null) {
      return const LoadingScreen();
    }

    // * Check if user is logged in
    if (authController.loggedIn == false) {
      return LoginView(authController: authController);
    } else {
      // ? User is logged in
      // * Check if user is assigned a company
      if (authController.user!.company == null) {
        return const CompanySelectionView();
      } else {
        return HomeView(
          authController: authController,
        );
      }
    }
  }
}
