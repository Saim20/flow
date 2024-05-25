import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:third_eye/src/helpers/styles.dart';
import 'package:third_eye/src/theme.dart';
import 'package:third_eye/src/widgets/home%20page/analysis/analysis_card.dart';
import 'package:third_eye/src/widgets/home%20page/news%20and%20reminder/news.dart';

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
                  padding: EdgeInsets.only(top: 10),
                  child: Text(
                    'My Dashboards',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    //Responsive
                    children: [
                      DashboardCard(
                        title: 'Sales',
                        unit: 'Taka',
                        amount: 325000,
                        date: DateTime.now(),
                        monthlyTarget: 5000000,
                        monthlyReached: 620000,
                      ),
                      DashboardCard(
                        title: 'Expense',
                        unit: 'Taka',
                        amount: 50000,
                        date: DateTime.now(),
                        monthlyTarget: 800000,
                        monthlyReached: 300000,
                      ),
                      DashboardCard(
                        title: 'Cash Collection',
                        unit: 'Taka',
                        amount: 40000,
                        date: DateTime.now(),
                        monthlyTarget: 5000000,
                        monthlyReached: 4000000,
                      ),
                      DashboardCard(
                        title: 'Due Accrued',
                        unit: 'Taka',
                        amount: 75000,
                        date: DateTime.now(),
                        monthlyTarget: 600000,
                        monthlyReached: 80000,
                      ),
                      DashboardCard(
                        title: 'RM Inventory Stock',
                        unit: 'Units',
                        amount: 4000,
                        date: DateTime.now(),
                        monthlyTarget: 200000,
                        monthlyReached: 12000,
                      ),
                      DashboardCard(
                        title: 'FG Inventory Stock',
                        unit: 'Units',
                        amount: 6000,
                        date: DateTime.now(),
                        monthlyTarget: 600000,
                        monthlyReached: 25000,
                      ),
                    ],
                  ),
                ),
                //Dashboard cards end
                //Analysis Cards
                const Padding(
                  padding: EdgeInsets.only(top: 10),
                  child: Text(
                    'Analysis Tab',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const SingleChildScrollView(
                  physics: BouncingScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  child: Row(children: [
                    AnalysisCard(
                        title: "Liquidity",
                        value: 1.27,
                        type: AnalysisIndicatorType.good),
                    AnalysisCard(
                        title: "Profitability",
                        value: 15,
                        type: AnalysisIndicatorType.medium),
                    AnalysisCard(
                        title: "Leverage",
                        value: 50,
                        type: AnalysisIndicatorType.bad),
                  ]),
                ),
                //Analysis Cards end
                const Padding(
                  padding: EdgeInsets.only(top: 10),
                  child: Text(
                    'News & Reminder',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const NewsAndReminders(),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: customElevatedButtonTheme!.copyWith(
                      backgroundColor: MaterialStatePropertyAll(buttonColor),
                      foregroundColor: MaterialStatePropertyAll(textColor),
                    ),
                    child: const Text('Edit Schedule'),
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Expanded(
                  flex: 3,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: customElevatedButtonTheme,
                    child: const Text('Create a New Schedule'),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
