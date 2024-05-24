import 'package:flutter/material.dart';

class EntryButton extends StatelessWidget {
  const EntryButton({
    super.key,
    required this.title,
    this.onPressed,
  });

  final String title;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
        backgroundColor: const Color.fromARGB(255, 0xe3, 0xf3, 0xff),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(20)),
        ),
      ),
      onPressed: onPressed,
      child: SizedBox(
          width: double.infinity,
          height: 60,
          //text on the left side
          child: Row(
            children: [
              const SizedBox(width: 20),
              Text(title, style: const TextStyle(fontSize: 16)),
            ],
          )),
    );
  }
}
