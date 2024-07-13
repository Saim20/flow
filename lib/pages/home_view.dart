import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:third_eye/controllers/auth_controller.dart';
import 'package:third_eye/controllers/data.dart';
import 'package:third_eye/helpers/styles.dart';
import 'package:third_eye/pages/create_process_view.dart';
import 'package:third_eye/pages/create_project_view.dart';
import 'package:third_eye/widgets/scheduler.dart';
import 'package:third_eye/samples.dart';
import 'package:third_eye/widgets/error_detector.dart';
import 'package:third_eye/widgets/news.dart';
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
          //Dashboard cards
          const Padding(
            padding: EdgeInsets.only(
              top: 10,
            ),
            child: SectionHeader(title: 'Dashboard'),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 220,
            child: ListView(
              physics: const BouncingScrollPhysics(),
              scrollDirection: Axis.horizontal,
              children: [
                SizedBox(
                  width: defaultPadding30,
                ),
                // TODO Replace with real data
                ...sampleDashboardCards,
                const SizedBox(
                  width: 20,
                ),
              ],
            ),
          ),
          //Dashboard cards end
          //Analysis Cards
          const Padding(
            padding: EdgeInsets.only(top: 10),
            child: SectionHeader(title: 'Analysis'),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 140,
            child: ListView(
              physics: const BouncingScrollPhysics(),
              scrollDirection: Axis.horizontal,
              children: [
                SizedBox(
                  width: defaultPadding30,
                ),
                // TODO Replace with real data
                ...sampleAnalysisCards,
              ],
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          //Analysis Cards end
          Padding(
            padding: EdgeInsets.only(right: defaultPadding30),
            child: const Row(
              children: [
                SectionHeader(title: 'News & Reminders'),
                Spacer(),
                //TODO: Add News if manager
                NewsEditButtons()
              ],
            ),
          ),
          const SizedBox(height: 10),

          Padding(
            padding: EdgeInsets.symmetric(horizontal: defaultPadding30),
            child: const NewsAndRemindersSection(),
          ),
          //News & Reminder end
          const SizedBox(height: 20),
          // Project Scheduler
          Padding(
            padding: EdgeInsets.only(right: defaultPadding30),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const SectionHeader(title: 'Project Scheduler'),
                Row(
                  children: [
                    ElevatedButton.icon(
                      onPressed: () {
                        context.push(CreateProjectView.routeName);
                      },
                      icon: const Icon(Icons.add),
                      label: const Text('Add Project'),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton.icon(
                      onPressed: () {
                        context.push(CreateProcessView.routeName);
                      },
                      icon: const Icon(Icons.add),
                      label: const Text('Add Process'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          const Scheduler(),
          // Project Scheduler end

          // Error Log
          const Padding(
            padding: EdgeInsets.only(top: 10),
            child: SectionHeader(title: 'Error Detector'),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: EdgeInsets.fromLTRB(sp, 0, sp, sp),
            child: const ErrorDetector(),
          ),
          // Error Log end
        ],
      ),
    );
  }
}
