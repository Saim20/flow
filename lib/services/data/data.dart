import 'package:flow/pages/attendance_view.dart';
import 'package:flow/pages/employee_profile_view.dart';
import 'package:flow/pages/entries_view.dart';
import 'package:flow/pages/hr_view.dart';
import 'package:flow/pages/leave_tracker_view.dart';
import 'package:flow/pages/reports_view.dart';
import 'package:flow/pages/setter.dart';

double sp = 30;

class PageGroup {
  PageGroup({
    required this.groupName,
    required this.pages,
    required this.route,
  });
  bool isExpanded = false;
  final String groupName;
  final String route;
  final List<String> pages;
}

// List<PageGroup> generatePageGroups() {
//   return pages.entries.map((entry) {
//     return PageGroup(groupName: entry.key, pages: entry.value);
//   }).toList();
// }

List<PageGroup> allPages = [
  PageGroup(
    groupName: 'Home',
    pages: [
      'Dashboard',
      'Analysis Tab',
      'News and Reminder',
      'Project Scheduler',
    ],
    route: Setter.routeName,
  ),
  PageGroup(
    groupName: 'Profile',
    pages: [],
    route: EmployeeProfileView.routeName,
  ),
  PageGroup(
    groupName: 'Entry',
    pages: [
      'Upturn Forms',
      'CSV Data Import',
      'Data Table',
      'Daily Input',
    ],
    route: EntriesView.routeName,
  ),
  PageGroup(
    groupName: 'Reports',
    pages: [
      'Tasks',
      'Reports',
    ],
    route: ReportsView.routeName,
  ),
  PageGroup(
    groupName: 'Clients & HR',
    pages: [],
    route: HrView.routeName,
  ),
  PageGroup(
    groupName: 'Leave Tracker',
    pages: [],
    route: LeaveTrackerView.routeName,
  ),
  PageGroup(
    groupName: 'Attendance',
    pages: [],
    route: AttendanceView.routeName,
  ),
];
