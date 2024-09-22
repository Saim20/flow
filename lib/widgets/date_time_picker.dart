import 'package:flow/helpers/date_time_helpers.dart';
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
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(widget.label, style: const TextStyle(fontSize: 18)),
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
    );
  }
}
