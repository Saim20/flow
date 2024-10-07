import 'package:flutter/material.dart';

class InPlaceTextEditor extends StatefulWidget {
  const InPlaceTextEditor({
    super.key,
    required this.controller,
    this.onChanged,
  });

  final TextEditingController controller;
  final ValueChanged<String>? onChanged;

  @override
  State<InPlaceTextEditor> createState() => _InPlaceTextEditorState();
}

class _InPlaceTextEditorState extends State<InPlaceTextEditor> {
  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        contentPadding: EdgeInsets.fromLTRB(8, 0, 8 , 0),
        isDense: true,
        fillColor: Colors.transparent,
      ),
      controller: widget.controller,
      onChanged: widget.onChanged,
      enabled: widget.onChanged != null,
    );
  }
}
