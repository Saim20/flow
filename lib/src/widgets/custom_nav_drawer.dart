import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:third_eye/src/controllers/auth/auth_controller.dart';
import 'package:third_eye/src/helpers/responsiveness.dart';
import 'package:third_eye/src/theme.dart';
import 'package:third_eye/src/widgets/logo_white.dart';
import '../pages/setter/home/data.dart';

class CustomNavDrawer extends StatefulWidget {
  const CustomNavDrawer({super.key, required this.authController});
  final AuthController authController;

  @override
  State<CustomNavDrawer> createState() => _CustomNavDrawerState();
}

class _CustomNavDrawerState extends State<CustomNavDrawer> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300, // needs to be constant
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
          ThirdEyeLogo(),
          Expanded(
            child: SingleChildScrollView(
              child: Column(children: [
                ...allPages.map((e) => PagesExpansionTile(pageGroup: e)),
                ...pageTiles
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class ThirdEyeLogo extends StatelessWidget {
  const ThirdEyeLogo({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      'assets/images/third_eye.svg',
      width: 200,
    );
  }
}

class PagesExpansionTile extends StatelessWidget {
  const PagesExpansionTile({super.key, required this.pageGroup});

  final PageGroup pageGroup;

  @override
  Widget build(BuildContext context) {
    String currentRoute =
        GoRouter.of(context).routerDelegate.currentConfiguration.uri.toString();
    return ExpansionTile(
      collapsedTextColor:
          currentRoute == pageGroup.route ? buttonColor : Colors.white,
      textColor: currentRoute == pageGroup.route ? buttonColor : Colors.white,
      collapsedIconColor: Colors.white,
      iconColor: buttonColor,
      shape: Border.all(
        style: BorderStyle.none,
      ),
      title: GestureDetector(
        onTap: () {
          context.go(pageGroup.route);
        },
        child: Text(
          pageGroup.groupName,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      children: pageGroup.pages
          .map(
            (headings) => Padding(
              padding: const EdgeInsets.fromLTRB(40, 0, 10, 10),
              child: Row(
                children: [
                  Text(
                    headings,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w200,
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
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
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          SvgPicture.asset('assets/images/pro.svg'),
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

List<ProPageTile> pageTiles =
    titles.map((title) => ProPageTile(title: title)).toList();
