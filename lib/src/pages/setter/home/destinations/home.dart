import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:upturn_linker/functions/responsiveness.dart';
import 'package:upturn_linker/src/helpers/styles.dart';
import 'package:upturn_linker/src/theme.dart';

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
            children: const [
              Padding(
                padding: EdgeInsets.only(top: 10),
                child: Text(
                  'My Dashboards',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(top: 10),
                child: Image(
                  image: AssetImage('assets/images/dashboard.png'),
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: EdgeInsets.only(top: 10),
                child: Text(
                  'My Project Management',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(top: 10),
                child: Image(
                  image: AssetImage('assets/images/dashboard2.png'),
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 10),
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
