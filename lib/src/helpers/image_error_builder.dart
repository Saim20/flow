import 'package:flutter/material.dart';

var imageErrorBuilder = (context, error, stackTrace) {
  return Container(
    // width: constraints.maxWidth,
    // height: constraints.maxHeight,
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.2),
      borderRadius: BorderRadius.circular(15),
    ),
    child: Center(
      child: Icon(
        Icons.error,
        size: 35,
        color: Colors.grey[700],
      ),
    ),
  );
};
