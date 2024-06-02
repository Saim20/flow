import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:third_eye/src/app.dart';
import 'package:third_eye/src/controllers/auth/auth_controller.dart';
import 'package:third_eye/src/controllers/data/data_controller.dart';
import 'package:third_eye/src/pages/setter/Pro/pro.dart';
import 'package:third_eye/src/pages/setter/home/entries/account_entry_view.dart';
import 'package:third_eye/src/pages/setter/home/entries/entries_view.dart';
import 'package:third_eye/src/pages/setter/home/project%20scheduler/project_scheduler_ev.dart';
import 'package:third_eye/src/pages/setter/home/reports/reports_view.dart';
import 'package:third_eye/src/pages/setter/home/profile/profile_view.dart';
import 'package:third_eye/src/pages/setter/login/forgot_password/forgot_password_view.dart';
import 'package:third_eye/src/pages/setter/login/signup/sign_up_view.dart';

import 'src/pages/setter/setter.dart';

final GlobalKey<NavigatorState> _rootNavigator = GlobalKey(debugLabel: 'root');
final GlobalKey<NavigatorState> _shellNavigator =
    GlobalKey(debugLabel: 'shell');

class AppRouter {
  final DataController dataController;
  final AuthController authController;
  late GoRouter router;

  AppRouter({
    required this.dataController,
    required this.authController,
  }) {
    router = GoRouter(
      navigatorKey: _rootNavigator,
      routes: [
        ShellRoute(
          navigatorKey: _shellNavigator,
          routes: [
            GoRoute(
              path: Setter.routeName,
              pageBuilder: (context, state) => NoTransitionPage(
                child: Setter(
                  authController: authController,
                  dataController: dataController,
                ),
              ),
            ),

            GoRoute(
                path: ProfileView.routeName,
                pageBuilder: (context, state) => NoTransitionPage(
                        child: ProfileView(
                      authController: authController,
                    ))),
GoRoute(path: ProjectSchedulerEmployeeViewPage.routeName,
              pageBuilder: (context, state) => NoTransitionPage(
                child: ProjectSchedulerEmployeeViewPage(
                  id: state.extra as String,
                ),
              )),
            GoRoute(
              path: EntriesView.routeName,
              pageBuilder: (context, state) => NoTransitionPage(
                child: EntriesView(
                  dataController: dataController,
                ),
              ),
            ),
            GoRoute(
              path: ReportsView.routeName,
              pageBuilder: (context, state) => NoTransitionPage(
                child: ReportsView(
                  dataController: dataController,
                ),
              ),
            ),
            GoRoute(
              path: ProView.routeName,
              pageBuilder: (context, state) => const NoTransitionPage(
                child: ProView(),
              ),
            ),
            GoRoute(
              path: SignUpView.routeName,
              pageBuilder: (context, state) => NoTransitionPage(
                child: SignUpView(
                  authController: authController,
                ),
              ),
            ),
            GoRoute(
              path: ForgotPasswordView.routeName,
              pageBuilder: (context, state) => NoTransitionPage(
                child: ForgotPasswordView(authController: authController),
              ),
            ),
            GoRoute(
              path: AccountEntryView.routeName,
              pageBuilder: (context, state) => NoTransitionPage(
                child: AccountEntryView(
                    data: state.extra as Map<String, String>,
                    dataController: dataController),
              ),
            ),
          ],
          builder: (context, state, child) {
            return Nav(
              dataController: dataController,
              authController: authController,
              child: child,
            );
          },
        )
      ],
    );
  }
}
