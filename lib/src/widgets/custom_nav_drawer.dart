import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:third_eye/src/controllers/auth/auth_controller.dart';
import 'package:third_eye/src/theme.dart';
import 'package:third_eye/src/widgets/greetings_panel.dart';
import 'package:third_eye/src/widgets/logo_white.dart';
import '../pages/setter/home/data.dart';

class CustomNavDrawer extends StatefulWidget {
  const CustomNavDrawer({super.key, required this.authController});
  final AuthController authController;

  @override
  State<CustomNavDrawer> createState() => _CustomNavDrawerState();
}

class _CustomNavDrawerState extends State<CustomNavDrawer> {
  final List<PageGroup> pageGroups = generatePageGroups();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      decoration: BoxDecoration(
        gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomLeft,
            colors: gradientColors),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Padding(
            padding: EdgeInsets.all(20),
            child: LogoWhite(),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  ...pageGroups
                    .map(
                      (e) => ExpansionTile(
                        collapsedTextColor: Colors.white,
                        textColor: buttonColor,
                        collapsedIconColor: Colors.white,
                        iconColor: buttonColor,
                        title: Text(e.groupName),
                        children: e.pages.entries
                            .map(
                              (e) => ListTile(
                                title: Padding(
                                  padding: const EdgeInsets.only(left: 20),
                                  child: Text(
                                    e.key,
                                    style: const TextStyle(color: Colors.white),
                                  ),
                                ),
                                onTap: () => context.go(e.value),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                    //.toList(),
                    ...pageTiles]
                    
              ),
            ),
          ),
          
        ],
      ),
    );
  }
}

class ProPageTile extends StatelessWidget {
  const ProPageTile({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Row(
    
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
    
        children: [
          Text(title, style: const TextStyle(color: Colors.white)),
          Icon(Icons.star, color: buttonColor),
        ],
      ),

      onTap: () => context.go('/pro'),
      
    );
  }
}

List<String> titles = [
  'Sales Analytics',
  'Market Analytics',
  'Budgeting & Forecasting',
  'HR Analytics',
  'Tax Optimization',
];

List<ProPageTile> pageTiles = titles.map((title) => ProPageTile(title: title)).toList();
