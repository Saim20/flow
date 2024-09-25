import 'package:flow/pages/create_client_view.dart';
import 'package:flow/pages/create_task_view.dart';
import 'package:flow/widgets/card_button.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flow/pages/create_process_view.dart';
import 'package:flow/pages/create_project_view.dart';
import 'package:flow/services/data_controller.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/pages/account_entry_view.dart';
import 'package:flow/data/theme.dart';
import 'package:flow/widgets/section_header.dart';

import '../widgets/entry_button.dart';

class EntriesView extends StatefulWidget {
  const EntriesView({
    super.key,
  });

  static const String routeName = '/entries';

  @override
  State<EntriesView> createState() => _EntriesViewState();
}

class _EntriesViewState extends State<EntriesView> {
  String selected = 'Inventory';

  List<String> inAppEntries = [
    'Sales',
    'Expense',
    'Cash Collection',
    'Due Accrued',
    'RM Inventory Count',
    'Finished Goods Inventory Count',
  ];

  @override
  void initState() {
    dataController.addListener(() {
      if (mounted) setState(() {});
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    const edgeInsets = EdgeInsets.fromLTRB(40, 10, 40, 0);
    return Center(
      child: ListView(
        children: [
          const Padding(
            padding: edgeInsets,
            child: Text(
              'Data Entry Made Easy!',
              style: TextStyle(
                fontSize: 30,
                color: vibrantBlue,
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(top: 10),
            child: SectionHeader(title: 'Scheduler'),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
            child: Wrap(
              children: [
                CardButton(
                  onPressed: () {
                    context.push(CreateProjectView.routeName);
                  },
                  icon: Icons.schedule_send,
                  label: 'Add Project',
                  textColor: Colors.white,
                  iconColor: Colors.white,
                  backgroundColor: Colors.orange[600]!,
                ),
                CardButton(
                  onPressed: () {
                    context.push(CreateTaskView.routeName);
                  },
                  icon: Icons.calendar_month,
                  label: 'Add Task',
                  textColor: Colors.white,
                  iconColor: Colors.white,
                  backgroundColor: Colors.green[600]!,
                ),
                CardButton(
                  onPressed: () {
                    context.push(CreateProcessView.routeName);
                  },
                  icon: Icons.settings,
                  label: 'Add Process',
                  textColor: Colors.white,
                  iconColor: Colors.white,
                  backgroundColor: vibrantBlue,
                ),
                CardButton(
                  onPressed: () {
                    // Go to Add Client
                    context.push(CreateClientView.routeName);
                  },
                  icon: Icons.corporate_fare,
                  label: 'Add Client',
                  textColor: Colors.white,
                  iconColor: Colors.white,
                  backgroundColor: Colors.purple[600]!,
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(top: 20),
            child: SectionHeader(title: 'Data Entry'),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Wrap(
              spacing: 40,
              runSpacing: 15,
              children: [
                ...inAppEntries.map(
                  (entry) => EntryButton(
                    title: entry,
                    backgroundColor: vibrantBlue,
                    foregroundColor: Colors.white,
                    onPressed: () {
                      GoRouter.of(context).go(
                        AccountEntryView.routeName,
                        extra: {'title': entry},
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
