import 'package:flutter/material.dart';

/// A custom button widget that shows a loading indicator when pressed.
class LoadingButton extends StatefulWidget {
  /// Creates a [LoadingButton].
  ///
  /// The [child] parameter is required and specifies the widget to display as the button's child.
  /// The [onPressed] parameter is a callback function that will be called when the button is pressed.
  /// The [style] parameter is an optional [ButtonStyle] that defines the button's visual appearance.
  const LoadingButton({
    super.key,
    required this.child,
    required this.onPressed,
    this.style,
  });

  /// The widget to display as the button's child.
  final Widget child;

  /// The callback function to be called when the button is pressed.
  final Function? onPressed;

  /// The visual style of the button.
  final ButtonStyle? style;

  @override
  State<LoadingButton> createState() => _LoadingButtonState();
}

class _LoadingButtonState extends State<LoadingButton> {
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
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
      child: isLoading ? const CircularProgressIndicator() : widget.child,
    );
  }
}
