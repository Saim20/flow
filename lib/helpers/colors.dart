import 'package:flow/models/task.dart';
import 'package:flutter/material.dart';

Color fromHex(String hex) {
  hex = hex.replaceAll('#', '');
  if (hex.length == 6) {
    hex = 'FF$hex';
  }
  return Color(int.parse(hex, radix: 16));
}

String toHex(Color color) {
  return color.value.toRadixString(16).substring(2);
}

String colorName(Color color) {
  if (color == Colors.red) {
    return 'Red';
  } else if (color == Colors.blue) {
    return 'Blue';
  } else if (color == Colors.green) {
    return 'Green';
  } else if (color == Colors.yellow) {
    return 'Yellow';
  } else if (color == Colors.purple) {
    return 'Purple';
  } else if (color == Colors.orange) {
    return 'Orange';
  } else if (color == Colors.pink) {
    return 'Pink';
  } else if (color == Colors.brown) {
    return 'Brown';
  } else if (color == Colors.grey) {
    return 'Grey';
  } else if (color == Colors.black) {
    return 'Black';
  } else if (color == Colors.white) {
    return 'White';
  } else {
    return 'Custom';
  }
}

Color fromName(String name) {
  if (name == 'Red') {
    return Colors.red;
  } else if (name == 'Blue') {
    return Colors.blue;
  } else if (name == 'Green') {
    return Colors.green;
  } else if (name == 'Yellow') {
    return Colors.yellow;
  } else if (name == 'Purple') {
    return Colors.purple;
  } else if (name == 'Orange') {
    return Colors.orange;
  } else if (name == 'Pink') {
    return Colors.pink;
  } else if (name == 'Brown') {
    return Colors.brown;
  } else if (name == 'Grey') {
    return Colors.grey;
  } else if (name == 'Black') {
    return Colors.black;
  } else if (name == 'White') {
    return Colors.white;
  } else {
    return Colors.black;
  }
}

Color getTaskStatusColor(Task task) {
  if (task.status == 'Not Started') {
    return Colors.grey[200]!;
  } else if (task.status == 'Ongoing') {
    return Colors.blue[200]!;
  } else if (task.status == 'Completed') {
    return Colors.green[200]!;
  } else if (task.status == 'Issue Raised') {
    return Colors.red[200]!;
  } else {
    return Colors.purple[200]!;
  }
}

Color getNoticePriorityColor(String priority) {
  if (priority == 'Urgent') {
    return Colors.purple;
  } else if (priority == 'High') {
    return Colors.red;
  } else if (priority == 'Medium') {
    return Colors.orange;
  } else {
    return Colors.green;
  }
}
