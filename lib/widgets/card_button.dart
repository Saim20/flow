import 'package:flutter/material.dart';

class CardButton extends StatelessWidget {
  const CardButton({
    super.key,
    required this.textColor,
    required this.iconColor,
    required this.backgroundColor,
    required this.icon,
    required this.label,
    this.onPressed,
  });

  final Color textColor;
  final Color iconColor;
  final Color backgroundColor;
  final IconData icon;
  final String label;
  final Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 10, bottom: 10),
      child: InkWell(
        onTap: onPressed,
        child: Card(
          color: onPressed == null ? Colors.grey : backgroundColor,
          child: SizedBox(
            height: 300,
            width: 400,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(
                    icon,
                    color: onPressed == null ? Colors.white : iconColor,
                    size: 60,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 25,
                      color: onPressed == null ? Colors.white : textColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
