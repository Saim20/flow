import 'package:flutter/material.dart';
import 'package:third_eye/main.dart';
import 'package:third_eye/src/controllers/auth/auth_controller.dart';
import 'package:third_eye/src/widgets/scheduler.dart';
import 'package:third_eye/src/samples.dart';
import 'package:third_eye/src/widgets/error_detector.dart';
import 'package:third_eye/src/widgets/news.dart';
import 'package:third_eye/src/widgets/section_header.dart';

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
                const SizedBox(
                  width: 40,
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
                const SizedBox(
                  width: 40,
                ),
                // TODO Replace with real data
                ...sampleAnalysisCards,
              ],
            ),
          ),
          //Analysis Cards end
          const Padding(
            padding: EdgeInsets.only(top: 10),
            child: SectionHeader(title: 'News & Reminders'),
          ),
          const SizedBox(height: 10),

          Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: NewsAndRemindersSection(
                authController: authController,
              )),
          //News & Reminder end

          // Project Scheduler
          const Padding(
            padding: EdgeInsets.only(top: 10),
            child: SectionHeader(title: 'Project Scheduler'),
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
          const Padding(
            padding: EdgeInsets.fromLTRB(40, 0, 40, 40),
            child: ErrorDetector(),
          ),
          // Error Log end
        ],
      ),
    );
  }
}
