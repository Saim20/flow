import 'package:flutter/material.dart';
import 'package:flow/models/employee.dart';

class MultiSelectChip extends StatefulWidget {
  const MultiSelectChip(
    this.memberList, {
    super.key,
    required this.onSelectionChanged,
    required this.text,
    required this.selectedChoices,
  });

  final List<Employee> memberList;
  final Function(List<Employee>) onSelectionChanged;
  final String text;
  final List<Employee> selectedChoices;

  @override
  State<MultiSelectChip> createState() => _MultiSelectChipState();
}

class _MultiSelectChipState extends State<MultiSelectChip> {
  _buildChoiceList() {
    List<Widget> choicesNotTicked = [];
    List<Widget> choicesTicked = [];

    for (var item in widget.memberList) {
      if (widget.selectedChoices.contains(item)) {
        choicesTicked.add(Container(
          padding: const EdgeInsets.all(2.0),
          child: ChoiceChip(
            label: Text(item.name),
            selected: widget.selectedChoices.contains(item),
            onSelected: (selected) {
              setState(() {
                widget.selectedChoices.contains(item)
                    ? widget.selectedChoices.remove(item)
                    : widget.selectedChoices.add(item);
                widget.onSelectionChanged(widget.selectedChoices);
              });
            },
          ),
        ));
      } else {
        choicesNotTicked.add(Container(
          padding: const EdgeInsets.all(2.0),
          child: ChoiceChip(
            label: Text(item.name),
            selected: widget.selectedChoices.contains(item),
            onSelected: (selected) {
              setState(() {
                widget.selectedChoices.contains(item)
                    ? widget.selectedChoices.remove(item)
                    : widget.selectedChoices.add(item);
                widget.onSelectionChanged(widget.selectedChoices);
              });
            },
          ),
        ));
      }
    }

    return [...choicesTicked, ...choicesNotTicked];
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.text,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        Wrap(
          children: _buildChoiceList(),
        ),
      ],
    );
  }
}
