import 'package:flow/widgets/in_place_text_editor.dart';
import 'package:flutter/material.dart';

Row editRow(String title, TextEditingController controller,
    Function(String value)? onchanged, bool isEditing,
    {bool isNumber = false}) {
  return Row(
    children: [
      SizedBox(
        width: 100,
        child: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      Text(' : '),
      Expanded(
        child: InPlaceTextEditor(
          controller: controller,
          onChanged: isEditing
              ? (value) {
                  if (onchanged != null) {
                    onchanged(value);
                  }
                }
              : null,
          isNumber: isNumber,
        ),
      ),
    ],
  );
}
