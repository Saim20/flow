import 'package:flutter/material.dart';
import 'package:third_eye/src/controllers/data/data_controller.dart';
import 'package:third_eye/src/helpers/date_time_helpers.dart';
import 'package:third_eye/src/theme.dart';
import 'package:third_eye/src/widgets/logo.dart';
import 'package:third_eye/src/widgets/responsive_card.dart';

class AccountEntryView extends StatefulWidget {
  const AccountEntryView(
      {super.key, required this.data, required this.dataController});
  final Map<String, String> data;
  final DataController dataController;

  static const String routeName = '/entry/sales';

  @override
  State<AccountEntryView> createState() => _AccountEntryViewState();
}

class _AccountEntryViewState extends State<AccountEntryView> {
  TextEditingController _dateController = TextEditingController();
  DateTime? _selectedDate;

  Future<void> _selectDate(BuildContext context) async {
    _selectedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (_selectedDate != null) {
      setState(() {
        _dateController.text = _selectedDate.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(40.0),
          child: ResponsiveCard(
            child: Column(
              children: [
                Text(
                  'Today\'s ${widget.data['title']!}',
                  style: const TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),

                // Inside the build method
                ElevatedButton(
                  onPressed: () {
                    _selectDate(context);
                  },
                  style: ButtonStyle(
                    backgroundColor: MaterialStatePropertyAll(
                      textColor,
                    ),
                    foregroundColor: const MaterialStatePropertyAll(
                      Colors.white,
                    ),
                  ),
                  child: Text(
                    _selectedDate == null
                        ? 'Select Date'
                        : dateTimeToFormattedString(_selectedDate!),
                  ),
                ),

                const SizedBox(height: 20),
                TextFormField(
                  decoration: const InputDecoration(
                    hintText: 'Amount',
                  ),
                ),
                const SizedBox(height: 20),

                ElevatedButton(onPressed: () {}, child: const Text('Submit')),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // After the build method
  @override
  void dispose() {
    _dateController.dispose();
    super.dispose();
  }
}
