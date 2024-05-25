import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:third_eye/src/controllers/data/data_controller.dart';
import 'package:third_eye/src/helpers/styles.dart';
import 'package:third_eye/src/pages/setter/home/entries/account_entry_view.dart';
import 'package:third_eye/src/theme.dart';
import 'package:third_eye/src/widgets/section_header.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../widgets/entry_button.dart';

class EntriesView extends StatefulWidget {
  const EntriesView({
    super.key,
    required this.dataController,
  });

  static const String routeName = '/entries';

  final DataController dataController;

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
    widget.dataController.addListener(() {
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
          Padding(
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
            child: SectionHeader(title: 'Upturn Sheets'),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Wrap(
              spacing: 40,
              runSpacing: 15,
              children: [
                ...widget.dataController.sheets!.map(
                  (entry) => EntryButton(
                    title: entry.name,
                    onPressed: () {
                      launchUrl(Uri.parse(entry.url),
                          mode: LaunchMode.externalNonBrowserApplication);
                    },
                  ),
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(top: 20),
            child: SectionHeader(title: 'CSV Data Import'),
          ),
          const Padding(
            padding: EdgeInsets.only(top: 20, left: 40),
            child: Text(
              'What is this file about',
            ),
          ),
          Padding(
            padding: edgeInsets,
            child: Row(
              children: [
                Expanded(
                  flex: 5,
                  child: TextFormField(
                    decoration: const InputDecoration(
                      hintText: 'Enter description',
                    ),
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  flex: 3,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: customElevatedButtonTheme,
                    child: const Text('Submit'),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: edgeInsets,
            child: Container(
              height: 160,
              decoration: BoxDecoration(
                color: textFieldColor,
              ),
              child: const Row(
                children: [
                  Padding(
                    padding: EdgeInsets.all(40.0),
                    child: Image(
                      image: AssetImage('assets/images/folder.png'),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(right: 20),
                      child: Text(
                        'Select/Upload file from your device',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          const SectionHeader(title: 'Data Tables'),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Wrap(
              spacing: 40,
              runSpacing: 15,
              children: [
                ...widget.dataController.dataTables!.map(
                  (entry) => EntryButton(
                    title: entry.name,
                    backgroundColor: textColor,
                    foregroundColor: Colors.white,
                    onPressed: () {
                      launchUrl(Uri.parse(entry.url),
                          mode: LaunchMode.externalNonBrowserApplication);
                    },
                  ),
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(top: 20),
            child: SectionHeader(title: 'Daily Input'),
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
                      GoRouter.of(context).go(AccountEntryView.routeName,
                          extra: {'title': entry});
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
