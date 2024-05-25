import 'package:flutter/material.dart';

class EntryButton extends StatelessWidget {
  const EntryButton({
    super.key,
    required this.title,
    this.backgroundColor,
    this.foregroundColor,
    this.onPressed,
  });

  final String title;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 400,
      child: TextButton(
        style: TextButton.styleFrom(
          backgroundColor:
              backgroundColor ?? const Color.fromARGB(255, 0xe3, 0xf3, 0xff),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(20)),
          ),
        ),
        onPressed: onPressed,
        child: SizedBox(
          height: 60,
          child: Center(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 16,
                color: foregroundColor,
              ),
              maxLines: 3,
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
