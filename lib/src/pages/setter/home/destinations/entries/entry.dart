import 'package:flutter/material.dart';
import 'package:third_eye/src/controllers/data/data_controller.dart';
import 'package:third_eye/src/helpers/styles.dart';
import 'package:third_eye/src/pages/setter/home/destinations/entries/account_entry_view.dart';
import 'package:third_eye/src/theme.dart';
import 'package:third_eye/src/widgets/text_field_button.dart';
import 'package:url_launcher/url_launcher.dart';

class EntryDestination extends StatefulWidget {
  const EntryDestination({
    super.key,
    required this.dataController,
  });

  static const String destinationName = 'Entry';

  final DataController dataController;

  @override
  State<EntryDestination> createState() => _EntryDestinationState();
}

class _EntryDestinationState extends State<EntryDestination> {
  String selected = 'Inventory';

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 10),
          child: Text(
            'Upturn Sheets',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        TextFieldButton(
              label:"Sales",
              onTap: () {
                Navigator.pushNamed(context, AccountEntryView.routeName, arguments: {
                  'Title': 'Sales',
                  'data': '325000'
                } );
              },
            ),
        ...widget.dataController.sheets!.map(
          (sheet) => Padding(
            padding: const EdgeInsets.only(top: 10),
            child: TextFieldButton(
              label: sheet.name,
              onTap: () {
                launchUrl(Uri.parse(sheet.url),
                    mode: LaunchMode.externalNonBrowserApplication);
              },
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.only(top: 10),
          child: Text(
            'Data Import',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.only(top: 10),
          child: Text(
            'What is this file about',
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 10),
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
          padding: const EdgeInsets.only(top: 10),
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
          child: Text(
            'My Data Tables',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.only(top: 10),
          child: Text(
            'Select a table to view',
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 10),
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
    );
  }
}
