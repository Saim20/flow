
import 'package:flutter/material.dart';
import 'package:third_eye/src/controllers/auth/auth_controller.dart';
import 'package:third_eye/src/models/member.dart';
import 'package:third_eye/src/models/task.dart';

import 'package:third_eye/src/pages/home_view.dart';
import 'package:third_eye/src/pages/login_view.dart';
import 'package:third_eye/src/pages/process_view.dart';
import 'package:third_eye/src/pages/task_details_view.dart';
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

  @override
  Widget build(BuildContext context) {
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
    return ProcessView();
  //  return TaskViewPage(task: Task(name: 'Task 1' , description: 'Task 1', id: '1' ,assignees: List<Member>.empty(), deadline: DateTime.now()),);
  }

}
