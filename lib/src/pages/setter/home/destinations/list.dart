import 'package:flutter/material.dart';
import 'package:upturn_linker/functions/date_time_converters.dart';
import 'package:upturn_linker/src/controllers/data_controller.dart';
import 'package:upturn_linker/src/helpers/styles.dart';
import 'package:upturn_linker/src/theme.dart';
import 'package:upturn_linker/src/widgets/text_field_button.dart';
import 'package:url_launcher/url_launcher.dart';

class ListDestination extends StatefulWidget {
  const ListDestination({
    super.key,
    required this.dataController,
  });

  static const String destinationName = 'Entry';

  final DataController dataController;

  @override
  State<ListDestination> createState() => _ListDestinationState();
}

class _ListDestinationState extends State<ListDestination> {
  String selectedMonth = monthName(getLastMonthNumber(DateTime.now().month));
  String selectedReport = 'Income Statement';

  List<String> outstandingBalance = [
    'Finished Goods Inventory',
    'Raw Materials Inventory',
    'Suppliers Due & Payments',
    'Receivalble Balance',
    'Prepaid Expenses',
    'Cash Transactions',
  ];

  List<String> reports = [
    'Income Statement',
    'Cashflow Statement',
    'Inventory Report',
    'Suppliers Due Report',
    'Receivables Report',
  ];

  List<String> months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 10),
          child: Text(
            'Outstanding Balance',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        ...outstandingBalance.map(
          (e) => Padding(
            padding: const EdgeInsets.only(top: 10),
            child: TextFieldButton(
              label: e,
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.only(top: 10),
          child: Text(
            'Download Reports',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.only(top: 10),
          child: Text(
            'Select your report',
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 10),
          child: DropdownButtonFormField<String>(
            items: [
              ...reports.map(
                (e) => DropdownMenuItem(
                  value: e,
                  child: Text(e),
                ),
              ),
            ],
            value: selectedReport,
            onChanged: (value) {
              setState(() {
                selectedReport = value!;
              });
            },
          ),
        ),
        const Padding(
          padding: EdgeInsets.only(top: 10),
          child: Text(
            'Select the month & year',
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 10),
          child: DropdownButtonFormField<String>(
            items: [
              ...months.map(
                (e) => DropdownMenuItem(
                  value: e,
                  child: Text(e),
                ),
              ),
            ],
            value: selectedMonth,
            onChanged: (value) {
              setState(() {
                selectedMonth = value!;
              });
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: 10),
          child: ElevatedButton(
            onPressed: () async {
              final url = await widget.dataController.getReportUrl(
                selectedReport,
                selectedMonth,
              );
              await launchUrl(Uri.parse(url));
            },
            child: const Text('Download Report'),
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}
