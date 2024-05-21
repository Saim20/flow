import 'package:flutter/material.dart';
import 'package:third_eye/src/helpers/styles.dart';
import 'package:third_eye/src/theme.dart';

import '../../../../widgets/dashboard_card.dart';

class HomeDestination extends StatefulWidget {
  const HomeDestination({super.key});

  static const String destinationName = 'Home';

  @override
  State<HomeDestination> createState() => _HomeDestinationState();
}

class _HomeDestinationState extends State<HomeDestination> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView(
            children: [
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
              Wrap(
                  //Responsive
                  spacing: 20,
                  runSpacing: 20,
                  children: [
                    DashboardCard(
                      title: 'Sales',
                      amount: 325000,
                      date: DateTime.now(),
                      monthlyTarget: 5000000,
                      monthlyReached: 620000,
                    ),
                    
                    DashboardCard(
                      title: 'Sales',
                      amount: 325000,
                      date: DateTime.now(),
                      monthlyTarget: 5000000,
                      monthlyReached: 620000,
                    ),
                    
                    DashboardCard(
                      title: 'Sales',
                      amount: 325000,
                      date: DateTime.now(),
                      monthlyTarget: 5000000,
                      monthlyReached: 620000,
                    ),
                    
                    DashboardCard(
                      title: 'Sales',
                      amount: 325000,
                      date: DateTime.now(),
                      monthlyTarget: 5000000,
                      monthlyReached: 620000,
                    ),
                  ]),
              // Padding(
              //   padding: EdgeInsets.only(top: 10),
              //   child: Image(
              //     image: AssetImage('assets/images/dashboard.png'),
              //     fit: BoxFit.cover,
              //   ),
              // ),
              const Padding(
                padding: EdgeInsets.only(top: 10),
                child: Text(
                  'My Project Management',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(top: 10),
                child: Image(
                  image: AssetImage('assets/images/dashboard2.png'),
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 10),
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
                    backgroundColor: MaterialStatePropertyAll(colorSchemeSeed),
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
    );
  }
}
