import 'package:flow/pages/admin_entry_view.dart';
import 'package:flow/pages/employee_profile_view.dart';
import 'package:flow/pages/entries_view.dart';
import 'package:flow/pages/tables_view.dart';
import 'package:flow/pages/reports_view.dart';
import 'package:flow/pages/setter.dart';

double sp = 30;

List<String> jobStatuses = [
  'Part Time',
  'Full Time',
  'Contract',
  'Internship',
  'Freelance',
  'Temporary',
  'Remote',
  'Volunteer',
  'Apprenticeship',
];

List<String> genders = [
  'Male',
  'Female',
  'Other',
];

List<String> maritalStatuses = [
  'Single',
  'Married',
  'Divorced',
  'Widowed',
];

List<String> bloodGroups = [
  'A+',
  'A-',
  'B+',
  'B-',
  'AB+',
  'AB-',
  'O+',
  'O-',
];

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
    groupName: 'Admin Entry',
    pages: [],
    route: AdminEntryView.routeName,
  ),
  PageGroup(
    groupName: 'Tables',
    pages: [],
    route: Tables.routeName,
  ),
  PageGroup(
    groupName: 'Reports',
    pages: [
      'Tasks',
      'Reports',
    ],
    route: ReportsView.routeName,
  ),
];
