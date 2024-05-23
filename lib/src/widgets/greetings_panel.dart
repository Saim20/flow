import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:third_eye/src/controllers/auth/auth_controller.dart';
import 'package:third_eye/src/helpers/responsiveness.dart';
import 'package:third_eye/src/pages/setter/home/home_view.dart';
import 'package:third_eye/src/pages/setter/home/profile/profile_view.dart';
import 'package:third_eye/src/widgets/logo_white.dart';

class GreetingsPanel extends StatelessWidget {
  const GreetingsPanel({
    super.key,
    required this.authController,
  });

  final AuthController authController;

  @override
  Widget build(BuildContext context) {
    return isWideScreen(context)
        ? Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Padding(
                padding: EdgeInsets.only(top: 20),
              child: LogoWhite()),
            const SizedBox(height: 10),
            Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const SizedBox(width: 10),
                  IconButton(
                    onPressed: () {
                      // TODO open notifications page
                    },
                    icon: const Icon(
                      Icons.notifications,
                      color: Colors.white,
                      size: 25,
                    ),
                  ),
                  const SizedBox(width: 10),
                  IconButton(
                    icon: CircleAvatar(
                      radius: 15,
                      backgroundImage:
                          authController.user!.profilePicture,
                    ),
                    onPressed: () {
                      Navigator.of(context)
                          .pushNamed(ProfileView.routeName);
                    },
                  ),
                  const SizedBox(width: 10),
                  Text(authController.user!.fullname,
                      style: const TextStyle(
                          color: Colors.white, fontSize: 20)),
                  const SizedBox(width: 10),
                ])
          ],
        )
        : Padding(
            padding: const EdgeInsets.fromLTRB(40, 25, 10, 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const LogoWhite(),
                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        // TODO open notifications page
                      },
                      icon: const Icon(
                        Icons.notifications,
                        color: Colors.white,
                        size: 40,
                      ),
                    ),
                    const SizedBox(width: 10),
                    IconButton(
                      onPressed: () {
                        Navigator.of(context)
                            .pushNamed(ProfileView.routeName);
                      },

                      icon: CircleAvatar(
                        radius: 20,
                        backgroundImage: authController.user!.profilePicture,
                      ),
                    ),
                    const SizedBox(width: 20),
                  ],
                ),
              ],
            ),
          );
  }
}
