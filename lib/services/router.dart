import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:third_eye/models/client.dart';
import 'package:third_eye/models/process.dart';
import 'package:third_eye/models/project.dart';
import 'package:third_eye/models/task.dart';
import 'package:third_eye/pages/all_tasks_view.dart';
import 'package:third_eye/pages/create_client_view.dart';
import 'package:third_eye/pages/create_process_view.dart';
import 'package:third_eye/pages/create_project_view.dart';
import 'package:third_eye/pages/create_task_view.dart';
import 'package:third_eye/pages/pro.dart';
import 'package:third_eye/pages/account_entry_view.dart';
import 'package:third_eye/pages/entries_view.dart';
import 'package:third_eye/pages/stage_details_view.dart';
import 'package:third_eye/pages/reports_view.dart';
import 'package:third_eye/pages/profile_view.dart';
import 'package:third_eye/pages/forgot_password_view.dart';
import 'package:third_eye/pages/sign_up_view.dart';
import 'package:third_eye/pages/task_details_view.dart';
import 'package:third_eye/widgets/nav.dart';

import '../pages/setter.dart';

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
              pageBuilder: (context, state) => NoTransitionPage(
                child: CreateProcessView(
                  process: state.extra as Process?,
                ),
              ),
            ),
            GoRoute(
              path: CreateProjectView.routeName,
              pageBuilder: (context, state) => NoTransitionPage(
                child: CreateProjectView(
                  project: (state.extra as Map<String, dynamic>?)?['project']
                      as Project?,
                ),
              ),
            ),
            GoRoute(
              path: CreateClientView.routeName,
              pageBuilder: (context, state) => NoTransitionPage(
                child: CreateClientView(
                  process: (state.extra as Map<String, dynamic>?)?['process']
                      as Process,
                  client: (state.extra as Map<String, dynamic>?)?['client']
                      as Client?,
                ),
              ),
            ),
            GoRoute(
              path: CreateTaskView.routeName,
              pageBuilder: (context, state) => NoTransitionPage(
                child: CreateTaskView(
                    project: (state.extra as Map<String, dynamic>?)?['project']
                        as Project?,
                    task: (state.extra as Map<String, dynamic>?)?['task']
                        as Task?),
              ),
            ),
            GoRoute(
              path: AllTasksView.routeName,
              pageBuilder: (context, state) => NoTransitionPage(
                child: AllTasksView(
                  project: state.extra as Project,
                ),
              ),
            ),
            GoRoute(
              path: StageDetailsView.routeName,
              pageBuilder: (context, state) => NoTransitionPage(
                child: StageDetailsView(
                  process: (state.extra as Map<String, dynamic>?)?['process']
                      as Process,
                  stage:
                      (state.extra as Map<String, dynamic>?)?['stage'] as Stage,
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
