import 'package:flow/widgets/news_and_reminders.dart';
import 'package:flow/widgets/tasks_overview.dart';
import 'package:flutter/material.dart';
import 'package:flow/services/auth_controller.dart';
import 'package:flow/widgets/scheduler.dart';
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
    return Scaffold(
      body: ListView(
        children: const [
          SectionHeader(title: 'News & Reminders'),
          SizedBox(height: 10),
          NewsAndRemindersSection(),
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
    );
  }
}
