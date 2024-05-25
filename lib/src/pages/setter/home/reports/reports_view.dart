import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:third_eye/src/controllers/data/data_controller.dart';
import 'package:third_eye/src/helpers/date_time_helpers.dart';
import 'package:third_eye/src/theme.dart';
import 'package:third_eye/src/widgets/section_header.dart';
import 'package:third_eye/src/widgets/text_field_button.dart';
import 'package:url_launcher/url_launcher.dart';

class ReportsView extends StatefulWidget {
  const ReportsView({
    super.key,
    required this.dataController,
  });

  static const String routeName = '/list';

  final DataController dataController;

  @override
  State<ReportsView> createState() => _ReportsViewState();
}

class _ReportsViewState extends State<ReportsView> {
  String selectedMonth = monthName(getLastMonthNumber(DateTime.now().month));
  String selectedReport = 'Income Statement';

  List<String> analyzedTables = [
    'Raw Materials Inventory',
    'Finished Goods Inventory',
    'Receivables Balance (Client-wise)',
    'Client wise Sales',
    'Region wise Sales',
    'Product wise Sales',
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
    const edgeInsets = EdgeInsets.fromLTRB(40, 10, 40, 0);
    return ListView(
      children: [
        Padding(
          padding: edgeInsets,
          child: Text(
            'Let Data Maximize Your Profits!',
            style: TextStyle(
              fontSize: 30,
              color: vibrantBlue,
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.only(top: 10),
          child: SectionHeader(title: 'Analyzed Tables'),
        ),
        ...analyzedTables.map(
          (e) => Padding(
            padding: edgeInsets,
            child: TextFieldButton(
              label: e,
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.only(top: 10),
          child: SectionHeader(title: 'Reports'),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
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
                  ],
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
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
                  ],
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: edgeInsets,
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
