import 'package:flutter/material.dart';

/// A custom button widget that shows a loading indicator when pressed.
class LoadingIconButton extends StatefulWidget {
  /// Creates a [LoadingIconButton].
  ///
  /// The [icon] parameter is required and specifies the widget to display as the button's child.
  /// The [onPressed] parameter is a callback function that will be called when the button is pressed.
  /// The [style] parameter is an optional [ButtonStyle] that defines the button's visual appearance.
  const LoadingIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.style,
  });

  /// The icon to display as the button's child.
  final Widget icon;

  /// The callback function to be called when the button is pressed.
  final Function? onPressed;

  /// The visual style of the button.
  final ButtonStyle? style;

  @override
  State<LoadingIconButton> createState() => _LoadingIconButtonState();
}

class _LoadingIconButtonState extends State<LoadingIconButton> {
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      style: widget.style,
      onPressed: widget.onPressed == null
          ? null
          : () async {
              setState(() {
                isLoading = true;
              });
              if (widget.onPressed != null) await widget.onPressed!();
              setState(() {
                isLoading = false;
              });
            },
      icon: isLoading ? const CircularProgressIndicator() : widget.icon,
    );
  }
}
