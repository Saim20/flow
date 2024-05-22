import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:third_eye/src/helpers/responsiveness.dart';
import 'package:third_eye/src/controllers/auth/auth_controller.dart';
import 'package:third_eye/src/controllers/data/data_controller.dart';
import 'package:third_eye/src/pages/setter/home/data.dart';
import 'package:third_eye/src/pages/setter/home/destinations/entries/entry.dart';
import 'package:third_eye/src/pages/setter/home/destinations/home.dart';
import 'package:third_eye/src/pages/setter/home/destinations/list.dart';
import 'package:third_eye/src/pages/setter/home/profile/profile_view.dart';
import 'package:third_eye/src/widgets/logo_white.dart';

class HomeView extends StatefulWidget {
  const HomeView({
    super.key,
    required this.authController,
    required this.dataController,
  });

  final AuthController authController;
  final DataController dataController;

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  PageController pageController = PageController();
  int index = 0;

  @override
  void initState() {
    widget.dataController.getSheets();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    SystemUiOverlayStyle systemUiOverlayStyle = const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    );
    SystemChrome.setSystemUIOverlayStyle(systemUiOverlayStyle);
    List<Widget> destinations = [
      const HomeDestination(),
      EntryDestination(
        dataController: widget.dataController,
      ),
      ListDestination(
        dataController: widget.dataController,
      ),
    ];
    return Scaffold(
      body: Column(
        children: [
          if (!isWideScreen(context)) // wide screen
          Container(
            width: screenWidth(context),
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.topLeft,
                radius: 2,
                colors: [
                  Color.fromARGB(255, 0x0b, 0x1d, 0x33),
                  Color.fromARGB(255, 0x00, 0x23, 0x66),
                ],
              ),
            ),
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(40, 25, 10, 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const LogoWhite(),
                        Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                // TODO open notifiacaions page
                              },
                              icon: const Icon(
                                Icons.notifications,
                                color: Colors.white,
                                size: 40,
                              ),
                            ),
                            const SizedBox(width: 10),
                            GestureDetector(
                              onTap: () {
                                Navigator.of(context)
                                    .pushNamed(ProfileView.routeName);
                              },
                              child: CircleAvatar(
                                radius: 20,
                                backgroundImage:
                                    widget.authController.user!.profilePicture,
                              ),
                            ),
                            const SizedBox(width: 20),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(40, 0, 0, 20),
                    child: Text(
                      'Greetings ${widget.authController.user!.fullname.split(' ')[0]}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 21,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: PageView(
              controller: pageController,
              children: destinations
                  .map((e) => Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 40),
                        child: e,
                      ))
                  .toList(),
              onPageChanged: (value) {
                setState(() {
                  index = value;
                });
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: isWideScreen(context)
          ? null
          : BottomNavigationBar(
              currentIndex: index,
              iconSize: 35,
              onTap: (value) {
                pageController.animateToPage(
                  value,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.ease,
                );
              },
              items: destinationsData.map((e) {
                late BottomNavigationBarItem item;
                e.forEach((key, value) {
                  item = BottomNavigationBarItem(
                    icon: Padding(
                      padding: const EdgeInsets.only(bottom: 5),
                      child: Icon(value),
                    ),
                    label: key,
                  );
                });
                return item;
              }).toList(),
            ),
    );
  }
}
