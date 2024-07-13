import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:third_eye/models/process.dart';
import 'package:third_eye/models/project.dart';
import 'package:third_eye/models/task.dart';
import 'package:third_eye/pages/create_process_view.dart';
import 'package:third_eye/pages/create_project_view.dart';
import 'package:third_eye/pages/create_task_view.dart';
import 'package:third_eye/pages/pro.dart';
import 'package:third_eye/pages/account_entry_view.dart';
import 'package:third_eye/pages/entries_view.dart';
import 'package:third_eye/pages/process_view.dart';
import 'package:third_eye/pages/reports_view.dart';
import 'package:third_eye/pages/profile_view.dart';
import 'package:third_eye/pages/forgot_password_view.dart';
import 'package:third_eye/pages/sign_up_view.dart';
import 'package:third_eye/pages/task_details_view.dart';
import 'package:third_eye/widgets/nav.dart';

import 'pages/setter.dart';

final GlobalKey<NavigatorState> _rootNavigator = GlobalKey(debugLabel: 'root');
final GlobalKey<NavigatorState> _shellNavigator =
    GlobalKey(debugLabel: 'shell');

class AppRouter {
  late GoRouter router;

  AppRouter() {
    router = GoRouter(
      navigatorKey: _rootNavigator,
      routes: [
        ShellRoute(
          navigatorKey: _shellNavigator,
          routes: [
            GoRoute(
              path: Setter.routeName,
              pageBuilder: (context, state) => const NoTransitionPage(
                child: Setter(),
              ),
            ),
            GoRoute(
              path: ProfileView.routeName,
              pageBuilder: (context, state) => const NoTransitionPage(
                child: ProfileView(),
              ),
            ),
            GoRoute(
              path: EntriesView.routeName,
              pageBuilder: (context, state) => const NoTransitionPage(
                child: EntriesView(),
              ),
            ),
            GoRoute(
              path: ReportsView.routeName,
              pageBuilder: (context, state) => const NoTransitionPage(
                child: ReportsView(),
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
              pageBuilder: (context, state) => const NoTransitionPage(
                child: SignUpView(),
              ),
            ),
            GoRoute(
              path: ForgotPasswordView.routeName,
              pageBuilder: (context, state) => const NoTransitionPage(
                child: ForgotPasswordView(),
              ),
            ),
            GoRoute(
              path: AccountEntryView.routeName,
              pageBuilder: (context, state) => NoTransitionPage(
                child: AccountEntryView(
                  data: state.extra as Map<String, String>,
                ),
              ),
            ),
            GoRoute(
              path: TaskViewPage.routeName,
              pageBuilder: (context, state) => NoTransitionPage(
                child: TaskViewPage(
                  task: state.extra as Task,
                ),
              ),
            ),
            GoRoute(
              path: CreateProcessView.routeName,
              pageBuilder: (context, state) => const NoTransitionPage(
                child: CreateProcessView(),
              ),
            ),
            GoRoute(
              path: CreateProjectView.routeName,
              pageBuilder: (context, state) => const NoTransitionPage(
                child: CreateProjectView(),
              ),
            ),
            GoRoute(
              path: CreateTaskView.routeName,
              pageBuilder: (context, state) => NoTransitionPage(
                child: CreateTaskView(
                  project: (state.extra as Map<String, dynamic>)['p'] != null
                      ? (state.extra as Map<String, dynamic>)['p'] as Project
                      : null,
                  task: (state.extra as Map<String, dynamic>)['t'] != null
                      ? (state.extra as Map<String, dynamic>)['t'] as Task
                      : null,
                ),
              ),
            ),
            GoRoute(
              path: ProcessView.routeName,
              pageBuilder: (context, state) => NoTransitionPage(
                child: ProcessView(
                  process: state.extra as Process,
                ),
              ),
            )
          ],
          builder: (context, state, child) {
            return Nav(
              child: child,
            );
          },
        )
      ],
    );
  }
}
