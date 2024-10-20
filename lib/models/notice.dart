import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

class Notice {
  String? id;
  String title;
  String description;
  String category;
  String priority;
  final List<String> departments;
  final List<String> attachmentLinks;
  final List<String> attachmentNames;
  DateTime publishedAt;
  DateTime endDate;

  Notice({
    this.id,
    required this.title,
    required this.description,
    required this.publishedAt,
    required this.endDate,
    required this.attachmentLinks,
    required this.attachmentNames,
    required this.departments,
    required this.category,
    required this.priority,
  });

  factory Notice.fromMap(Map<String, dynamic> map, String id) {
    return Notice(
      id: id,
      title: map['title'],
      description: map['description'],
      publishedAt: (map['publishedAt'] as Timestamp).toDate(),
      endDate: (map['endDate'] as Timestamp).toDate(),
      attachmentLinks: List<String>.from(map['attachmentLinks'] ?? []),
      attachmentNames: List<String>.from(map['attachmentNames'] ?? []),
      departments: List<String>.from(map['departments'] ?? []),
      category: map['category'],
      priority: map['priority'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'publishedAt': publishedAt,
      'endDate': endDate,
      'attachmentLinks': attachmentLinks,
      'attachmentNames': attachmentNames,
      'departments': departments,
      'category': category,
      'priority': priority,
    };
  }

  String toJson() {
    final map = toMap();
    map['publishedAt'] = publishedAt.toString();
    map['endDate'] = endDate.toString();
    return jsonEncode(map);
  }

  factory Notice.fromJson(String source) {
    Map<String, dynamic> map = jsonDecode(source);
    map['publishedAt'] = Timestamp.fromDate(DateTime.parse(map['publishedAt']));
    map['endDate'] = Timestamp.fromDate(DateTime.parse(map['endDate']));
    return Notice.fromMap(map, map['id']);
  }
}
