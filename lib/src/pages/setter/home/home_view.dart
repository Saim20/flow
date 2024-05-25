import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:third_eye/src/pages/setter/home/reports/reports_view.dart';
import 'package:third_eye/src/widgets/errors/error_detect.dart';
import 'package:third_eye/src/widgets/home%20page/analysis/analysis_card.dart';
import 'package:third_eye/src/widgets/home%20page/news%20and%20reminder/news.dart';
import 'package:third_eye/src/widgets/home%20page/project%20scheduler/project_scheduler.dart';
import 'package:third_eye/src/widgets/section_header.dart';

import '../../../widgets/home page/dashboard/dashboard_card.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  static const String routeName = '/home';

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: ListView(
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
                      DashboardCard(
                        title: 'Sales',
                        targetText: 'Monthly Target Achieved',
                        amount: 325000,
                        date: DateTime.now(),
                        monthlyTarget: 5000000,
                        monthlyReached: 620000,
                      ),
                      DashboardCard(
                        title: 'Expense',
                        targetText: 'Monthly Budget Exhausted',
                        amount: 50000,
                        date: DateTime.now(),
                        monthlyTarget: 800000,
                        monthlyReached: 300000,
                      ),
                      DashboardCard(
                        title: 'Cash Collection',
                        targetText: 'Monthly Cash Collected',
                        amount: 40000,
                        date: DateTime.now(),
                        monthlyTarget: 5000000,
                        monthlyReached: 4000000,
                      ),
                      DashboardCard(
                        title: 'Due Accrued',
                        targetText: 'Monthly Due Accrued',
                        amount: 75000,
                        date: DateTime.now(),
                        monthlyTarget: 600000,
                        monthlyReached: 80000,
                      ),
                      DashboardCard(
                        title: 'RM Inventory Stock',
                        targetText: 'Monthly RM Purchased',
                        amount: 4000,
                        date: DateTime.now(),
                        monthlyTarget: 200000,
                        monthlyReached: 12000,
                      ),
                      DashboardCard(
                        title: 'FG Inventory Stock',
                        targetText: 'Monthly FG Delivered',
                        amount: 6000,
                        date: DateTime.now(),
                        monthlyTarget: 600000,
                        monthlyReached: 25000,
                      ),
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
                      AnalysisCard(
                        title: "Liquidity",
                        value: "1.27",
                        type: AnalysisIndicatorType.good,
                        dateTime: DateTime.now(),
                      ),
                      AnalysisCard(
                        title: "Profitability",
                        value: "15%",
                        type: AnalysisIndicatorType.medium,
                        dateTime: DateTime.now(),
                      ),
                      AnalysisCard(
                        title: "Leverage",
                        value: "50%",
                        type: AnalysisIndicatorType.bad,
                        dateTime: DateTime.now(),
                      ),
                    ],
                  ),
                ),
                //Analysis Cards end
                const Padding(
                  padding: EdgeInsets.only(top: 10),
                  child: SectionHeader(title: 'News & Reminders'),
                ),
                const SizedBox(height: 10),

                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 40),
                  child: NewsAndReminders(),
                ),
                //News & Reminder end

                // Project Scheduler
                const Padding(
                  padding: EdgeInsets.only(top: 10),
                  child: SectionHeader(title: 'Project Scheduler'),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: Column(
                    children: [
                      ProjectSchedulerCard(
                        taskName: "Insert Task Name",
                        projectName: "Third-Eye Product Launch",
                        dept: "Marketing",
                        date: DateTime(2024, 6, 11),
                        status: "Not Started",
                        priority: 1,
                        assignedUsers: const [
                          "Ashraful Islam",
                          "Zarif Alam",
                          "Rashid Hossain",
                          "Alamin Kabir",
                          "Shariful Islam"
                        ],
                      ),
                      ProjectSchedulerCard(
                        taskName: "Insert Task Name",
                        projectName: "Business Development",
                        dept: "Sales",
                        date: DateTime(2024, 1, 1),
                        status: "Not Started",
                        priority: 2,
                        assignedUsers: const [
                          "Rashid Hossain",
                          "Alamin Kabir",
                          "Shariful Islam"
                        ],
                      ),
                      ProjectSchedulerCard(
                        taskName: "Insert Task Name",
                        projectName: "Analytics Integration",
                        dept: "Accounting",
                        date: DateTime(2024, 11, 1),
                        status: "Not Started",
                        priority: 3,
                        assignedUsers: const [
                          "Zarif Alam",
                          "Rashid Hossain",
                          "Alamin Kabir"
                        ],
                      ),
                    ],
                  ),
                ),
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
          ),
        ],
      ),
    );
  }
}
