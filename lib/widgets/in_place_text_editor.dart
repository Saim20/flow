import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class InPlaceTextEditor extends StatefulWidget {
  const InPlaceTextEditor({
    super.key,
    required this.controller,
    this.onChanged,
    this.isNumber = false,
  });

  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final bool isNumber;

  @override
  State<InPlaceTextEditor> createState() => _InPlaceTextEditorState();
}

class _InPlaceTextEditorState extends State<InPlaceTextEditor> {
  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        contentPadding: EdgeInsets.fromLTRB(8, 0, 8, 0),
        isDense: true,
        fillColor: Colors.grey.withAlpha(20),
      ),
      controller: widget.controller,
      keyboardType: widget.isNumber ? TextInputType.number : TextInputType.text,
      inputFormatters: !widget.isNumber
          ? null
          : [
              FilteringTextInputFormatter.digitsOnly,
            ],
      onChanged: widget.onChanged,
      enabled: widget.onChanged != null,
    );
  }
}
