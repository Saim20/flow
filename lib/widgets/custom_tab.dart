import 'package:flutter/material.dart';

class CustomTab extends StatelessWidget {
  const CustomTab({
    super.key,
    this.hasDivider = false,
    required this.text,
    this.icon,
  });

  final String text;
  final Icon? icon;
  final bool hasDivider;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 60 + MediaQuery.paddingOf(context).bottom,
      padding: EdgeInsets.zero,
      margin: EdgeInsets.zero,
      decoration: BoxDecoration(
        border: Border(
          right: hasDivider
              ? BorderSide(color: Colors.grey[600]!, width: 2)
              : BorderSide.none,
        ),
      ),
      child: Center(
        child: Text(
          text,
          maxLines: 2,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
