import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:third_eye/src/pages/setter/home/entries/account_entry_view.dart';
import 'package:third_eye/src/pages/setter/home/entries/entries_view.dart';
import 'package:third_eye/src/pages/setter/setter.dart';

List<Map<String, IconData>> destinationsData = [
  {
    'Home': Icons.home_outlined,
  },
  {
    'Entry': EvaIcons.editOutline,
  },
  {
    'List': Icons.list_alt_outlined,
  },
];

// Group Name: Page Name : Page route TODO Update the page names accordingly!
Map<String, Map<String, String>> pages = {
  'Home':{"Dashboard":Setter.routeName,
          "Analysis":"/analysis",
          "News and Reminder": "/news",
          "Project Scheduler": "/scheduler"},

  'Entry':{"Account Entry":EntriesView.routeName,
          "Upturn Forms":"/upturn_forms",
          "CSV Data Import":"/csv_import",
          "Data Table":"/data_table",
          "Daily Input":"/daily_input"},
  'List':{"Analyzed Tables":"/analyzed_tables",
          "Reports":"/reports"},
  
  };

class PageGroup{
  PageGroup({required this.groupName, required this.pages});
  bool isExpanded = false;
  final String groupName;

  final Map<String, String> pages ;
  }
List<PageGroup> generatePageGroups() {
  return pages.entries.map((entry) {
    return PageGroup(groupName: entry.key, pages: entry.value);
  }).toList();
}
