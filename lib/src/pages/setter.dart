import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:third_eye/main.dart';

import 'package:third_eye/src/pages/home_view.dart';
import 'package:third_eye/src/pages/login_view.dart';
import 'package:third_eye/src/widgets/loading_screen.dart';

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

  bool retrieved = false;

  @override
  Widget build(BuildContext context) {
    // * Loading state
    if (authController.loggedIn == true && authController.user == null) {
      return const LoadingScreen();
    }

    // * Check if user is logged in
    if (authController.loggedIn == false) {
      return LoginView(authController: authController);
    } else {
      if (!retrieved) {
        retrieveData();
      }
      return HomeView(
        authController: authController,
      );
    }
    // return ProjectScheduler();
  }

  void retrieveData() {
    dataController.retrieveCompanyMembers().then((value) {
      if (value == 'success') {
        log('Members retrieved');
        dataController.retrieveCompanyProjects().then((value) {
          if (value == 'success') {
            log('Projects retrieved');
            dataController.retrieveCompanyProcesses().then((value) {
              if (value == 'success') {
                log('Processes retrieved');
              } else {
                log(value);
              }
            });
          } else {
            log(value);
          }
        });
      } else {
        log(value);
      }
    });
  }
}
