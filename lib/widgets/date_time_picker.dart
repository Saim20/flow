import 'package:flow/constants/theme.dart';
import 'package:flow/helpers/date_time_helpers.dart';
import 'package:flow/helpers/styles.dart';
import 'package:flow/widgets/input_header.dart';
import 'package:flutter/material.dart';

class DateTimePicker extends StatefulWidget {
  const DateTimePicker({
    super.key,
    required this.label,
    required this.date,
    required this.onChanged,
    this.icon = Icons.calendar_today,
  });

  final String label;
  final DateTime date;
  final IconData icon;
  final ValueChanged<DateTime> onChanged;

  @override
  State<DateTimePicker> createState() => _DateTimePickerState();
}

class _DateTimePickerState extends State<DateTimePicker> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: blue2,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: defaultPadding10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            InputHeader(title: widget.label),
            const SizedBox(width: 10),
            TextButton.icon(
              onPressed: () async {
                final now = DateTime.now();
                final DateTime? picked = await showDatePicker(
                  context: context,
                  initialDate: widget.date,
                  firstDate: DateTime(now.year),
                  lastDate: DateTime(now.year + 5),
                );
                if (picked != null) {
                  widget.onChanged(picked);
                }
              },
              icon: Icon(widget.icon),
              label: Text(dateTimeToDDMMMMYYYY(widget.date)),
            ),
          ],
        ),
      ),
    );
  }
}
