import 'package:flutter/material.dart';
import 'package:third_eye/services/auth_controller.dart';
import 'package:third_eye/helpers/styles.dart';
import 'package:third_eye/widgets/news.dart';
import 'package:third_eye/widgets/scheduler.dart';
import 'package:third_eye/widgets/section_header.dart';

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
        children: [
          Padding(
            padding: EdgeInsets.only(right: defaultPadding),
            child: const Row(
              children: [
                SectionHeader(title: 'News & Reminders'),
                Spacer(),
                //TODO: Add News if manager
                // NewsEditButtons()
              ],
            ),
          ),
          const SizedBox(height: 10),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: defaultPadding),
            child: const NewsAndRemindersSection(),
          ),
          //News & Reminder end
          const SizedBox(height: 20),
          // Project Scheduler
          const SectionHeader(title: 'Project Scheduler'),
          const SizedBox(height: 10),
          const Scheduler(),
          // Project Scheduler end
        ],
      ),
    );
  }
}
