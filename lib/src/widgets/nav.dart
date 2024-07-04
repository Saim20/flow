import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:third_eye/main.dart';
import 'package:third_eye/src/helpers/responsiveness.dart';
import 'package:third_eye/src/pages/profile_view.dart';
import 'package:third_eye/src/theme.dart';
import 'package:third_eye/src/widgets/custom_nav_drawer.dart';
import 'package:third_eye/src/widgets/logo_white.dart';
import 'package:third_eye/src/widgets/third_eye_logo.dart';

class Nav extends StatefulWidget {
  const Nav({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  State<Nav> createState() => _NavState();
}

class _NavState extends State<Nav> {
  @override
  void initState() {
    authController.addListener(() {
      setState(() {});
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var showLoading =
        (authController.loggedIn == true && authController.user == null);
    return Scaffold(
      body: Container(
        width: screenWidth(context),
        height: screenHeight(context),
        decoration: BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomLeft,
              colors: gradientColors),
        ),
        child: Row(
          children: [
            if (isWideScreen(context))
              Builder(builder: (context) {
                if (showLoading) {
                  return const SizedBox();
                }
                // * Check if user is not logged in
                if (!authController.loggedIn) {
                  return SizedBox(
                    width: screenWidth(context) / 3,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 40, vertical: 50),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const LogoWhite(),
                          const SizedBox(
                            height: 10,
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          SvgPicture.asset('assets/images/supercharge.svg'),
                          const Text(
                            'your business growth with',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          const ThirdEyeLogo(),
                        ],
                      ),
                    ),
                  );
                } else {
                  return CustomNavDrawer(
                    authController: authController,
                  );
                }
              }),
            Expanded(
              child: ClipRRect(
                borderRadius: showLoading
                    ? const BorderRadius.only(
                        topLeft: Radius.circular(0),
                        bottomLeft: Radius.circular(0),
                      )
                    : const BorderRadius.only(
                        topLeft: Radius.circular(20),
                        bottomLeft: Radius.circular(20),
                      ),
                child: Scaffold(
                  //main app body
                  body: SafeArea(
                    child: Column(
                      children: [
                        authController.loggedIn && authController.user != null
                            ? Padding(
                                padding:
                                    const EdgeInsets.fromLTRB(40, 30, 30, 10),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        'Greetings, ${authController.user!.fullname}!',
                                        style: const TextStyle(
                                          fontSize: 30,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        IconButton(
                                          icon: const Icon(
                                            Icons.notifications,
                                            size: 40,
                                          ),
                                          onPressed: () {
                                            // TODO Notifications
                                          },
                                        ),
                                        IconButton(
                                          onPressed: () {
                                            context.go(ProfileView.routeName);
                                          },
                                          icon: CircleAvatar(
                                            radius: 20,
                                            backgroundImage: authController
                                                .user!.profilePicture,
                                          ),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              )
                            : const SizedBox(),
                        Expanded(
                          child: widget.child,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
