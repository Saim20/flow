import 'package:flutter/material.dart';
import 'package:third_eye/controllers/auth_controller.dart';
import 'package:third_eye/pages/create_project_view.dart';
import 'package:third_eye/pages/create_task_view.dart';
import 'package:third_eye/pages/home_view.dart';
import 'package:third_eye/pages/login_view.dart';

import 'package:third_eye/pages/create_process_view.dart';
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
    return CreateProjectView();
    // * Loading state
    // if (authController.loggedIn == true && authController.user == null) {
    //   return const LoadingScreen();
    // }

    // // * Check if user is logged in
    // if (authController.loggedIn == false) {
    //   return LoginView(authController: authController);
    // } else {
    //   return HomeView(
    //     authController: authController,
    //   );
    // }
    //  return TaskViewPage(task: Task(name: 'Task 1' , description: 'Task 1', id: '1' ,assignees: List<Member>.empty(), deadline: DateTime.now()),);
  }
}
