import 'package:flow/models/leave_request.dart';
import 'package:flow/models/employee.dart';
import 'package:flow/models/notice.dart';
import 'package:flow/pages/add_notice_view.dart';
import 'package:flow/pages/admin_entry_view.dart';
import 'package:flow/pages/attendance_view.dart';
import 'package:flow/pages/lead_details_view.dart';
import 'package:flow/pages/employee/employee_edit_view.dart';
import 'package:flow/pages/employee_profile_view.dart';
import 'package:flow/pages/project_details_view.dart';
import 'package:flow/pages/tables_view.dart';
import 'package:flow/pages/leave_application_details_view.dart';
import 'package:flow/pages/leave_application_view.dart';
import 'package:flow/pages/leave_tracker_view.dart';
import 'package:flow/pages/notice_details_view.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flow/models/lead.dart';
import 'package:flow/models/process.dart';
import 'package:flow/models/project.dart';
import 'package:flow/models/task.dart';
import 'package:flow/pages/all_tasks_view.dart';
import 'package:flow/pages/create_lead_view.dart';
import 'package:flow/pages/create_process_view.dart';
import 'package:flow/pages/create_project_view.dart';
import 'package:flow/pages/create_task_view.dart';
import 'package:flow/pages/pro.dart';
import 'package:flow/pages/account_entry_view.dart';
import 'package:flow/pages/entries_view.dart';
import 'package:flow/pages/stage_details_view.dart';
import 'package:flow/pages/reports_view.dart';
import 'package:flow/pages/profile_view.dart';
import 'package:flow/pages/forgot_password_view.dart';
import 'package:flow/pages/sign_up_view.dart';
import 'package:flow/pages/task_details_view.dart';
import 'package:flow/widgets/nav.dart';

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
              path: TaskDetailsView.routeName,
              pageBuilder: (context, state) => NoTransitionPage(
                child: TaskDetailsView(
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
              path: CreateLeadView.routeName,
              pageBuilder: (context, state) => NoTransitionPage(
                child: CreateLeadView(
                  process: (state.extra as Map<String, dynamic>?)?['process']
                      as Process,
                  lead:
                      (state.extra as Map<String, dynamic>?)?['lead'] as Lead?,
                ),
              ),
            ),
            GoRoute(
              path: CreateTaskView.routeName,
              pageBuilder: (context, state) => NoTransitionPage(
                child: CreateTaskView(
                  project: (state.extra as Map<String, dynamic>?)?['project']
                      as Project?,
                  task:
                      (state.extra as Map<String, dynamic>?)?['task'] as Task?,
                  department: (state.extra
                      as Map<String, dynamic>?)?['department'] as String?,
                  process: (state.extra as Map<String, dynamic>?)?['process']
                      as Process?,
                  currentStage: (state.extra
                      as Map<String, dynamic>?)?['currentStage'] as String?,
                ),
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
              path: Tables.routeName,
              pageBuilder: (context, state) => const NoTransitionPage(
                child: Tables(),
              ),
            ),
            GoRoute(
              path: EmployeeEditView.routeName,
              pageBuilder: (context, state) => NoTransitionPage(
                child: EmployeeEditView(
                  member: state.extra as Employee,
                ),
              ),
            ),
            GoRoute(
              path: EmployeeProfileView.routeName,
              pageBuilder: (context, state) => const NoTransitionPage(
                child: EmployeeProfileView(),
              ),
            ),
            GoRoute(
              path: LeadDetailsView.routeName,
              pageBuilder: (context, state) => NoTransitionPage(
                child: LeadDetailsView(
                  lead: state.extra as Lead,
                ),
              ),
            ),
            GoRoute(
              path: NoticeDetailsView.routeName,
              pageBuilder: (context, state) => NoTransitionPage(
                child: NoticeDetailsView(
                  notice: state.extra as Notice,
                ),
              ),
            ),
            GoRoute(
              path: AddNoticeView.routeName,
              pageBuilder: (context, state) => const NoTransitionPage(
                child: AddNoticeView(),
              ),
            ),
            GoRoute(
              path: LeaveApplicationView.routeName,
              pageBuilder: (context, state) => const NoTransitionPage(
                child: LeaveApplicationView(),
              ),
            ),
            GoRoute(
              path: LeaveTrackerView.routeName,
              pageBuilder: (context, state) => const NoTransitionPage(
                child: LeaveTrackerView(),
              ),
            ),
            GoRoute(
              path: AttendanceView.routeName,
              pageBuilder: (context, state) => const NoTransitionPage(
                child: AttendanceView(),
              ),
            ),
            GoRoute(
              path: AdminEntryView.routeName,
              pageBuilder: (context, state) => const NoTransitionPage(
                child: AdminEntryView(),
              ),
            ),
            GoRoute(
              path: ProjectDetailsView.routeName,
              pageBuilder: (context, state) => NoTransitionPage(
                child: ProjectDetailsView(project: state.extra as Project,),
              ),
            ),
            GoRoute(
              path: LeaveApplicationDetailsView.routeName,
              pageBuilder: (context, state) => NoTransitionPage(
                child: LeaveApplicationDetailsView(
                  leaveRequest: state.extra as LeaveRequest,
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
