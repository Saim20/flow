import 'package:flow/pages/home_segments/notices.dart';
import 'package:flow/pages/home_segments/tasks_overview.dart';
import 'package:flutter/material.dart';
import 'package:flow/services/auth/auth_controller.dart';
import 'package:flow/pages/home_segments/scheduler.dart';
import 'package:flow/widgets/section_header.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key, required this.authController});

  static const String routeName = '/home';

  final AuthController authController;

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(title: 'Notices & Reminders'),
            SizedBox(height: 10),
            NoticesSection(),
            SizedBox(height: 20),
            SectionHeader(title: 'Tasks Overview'),
            SizedBox(height: 10),
            TasksOverview(),
            SizedBox(height: 20),
            SectionHeader(title: 'Processs Scheduler'),
            SizedBox(height: 10),
            Scheduler(),
          ],
        ),
      ),
    );
  }
}
