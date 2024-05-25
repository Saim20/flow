import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:third_eye/src/controllers/data/data_controller.dart';
import 'package:third_eye/src/helpers/styles.dart';
import 'package:third_eye/src/pages/setter/home/entries/account_entry_view.dart';
import 'package:third_eye/src/theme.dart';
import 'package:third_eye/src/widgets/section_header.dart';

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
    'Additional Due Accrued',
  ];

  @override
  Widget build(BuildContext context) {
    const edgeInsets = EdgeInsets.fromLTRB(40, 10, 40, 0);
    return Center(
      child: ListView(
        children: [
          const SectionHeader(title: 'Upturn Sheets'),
          const SizedBox(height: 10),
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
                      context.go(AccountEntryView.routeName,
                          extra: {'title': entry.url});
                    },
                  ),
                ),
              ],
            ),
          ),

          // ...inAppEntries.map(
          //   (entry) => Padding(
          //     padding: const EdgeInsets.only(top: 10),
          //     child: EntryButton(
          //       title: entry,
          //       onPressed: () {
          //         context.go(AccountEntryView.routeName, extra: {'title': entry});
          //       },
          //     ),
          //   ),
          // ),
          // ListenableBuilder(
          //   listenable: widget.dataController,
          //   builder: (context, child) {
          //     if (widget.dataController.sheets == null) {
          //       return const CircularProgressIndicator();
          //     }
          //     return Column(
          //       children: [
          //         ...widget.dataController.sheets!.map(
          //           (sheet) => Padding(
          //             padding: const EdgeInsets.only(top: 10),
          //             child: EntryButton(
          //               title: sheet.name,
          //               onPressed: () {
          //                 launchUrl(
          //                   Uri.parse(sheet.url),
          //                   mode: LaunchMode.externalNonBrowserApplication,
          //                 );
          //               },
          //             ),
          //           ),
          //         )
          //       ],
          //     );
          //   },
          // ),
          const Padding(
            padding: EdgeInsets.only(top: 10),
            child: SectionHeader(title: 'CSV Data Import'),
          ),
          const Padding(
            padding: EdgeInsets.only(top: 10, left: 40),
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
                const SizedBox(width: 10),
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
          const Padding(
            padding: EdgeInsets.only(top: 10),
            child: SectionHeader(title: 'Data Tables'),
          ),
          const Padding(
            padding: edgeInsets,
            child: Text(
              'Select a table to view',
            ),
          ),
          Padding(
            padding: edgeInsets.copyWith(bottom: 40),
            child: DropdownButtonFormField<String>(
              items: const [
                DropdownMenuItem(value: 'Inventory', child: Text('Inventory')),
                DropdownMenuItem(value: 'Expense', child: Text('Expense')),
                DropdownMenuItem(value: 'Sales', child: Text('Sales')),
                DropdownMenuItem(value: 'Orders', child: Text('Orders')),
              ],
              value: selected,
              onChanged: (value) {
                setState(() {
                  selected = value!;
                });
              },
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
