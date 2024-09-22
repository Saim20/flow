import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

class Notice {
  String? id;
  String title;
  String description;
  final List<String> attachments;
  DateTime publishedAt;
  DateTime endDate;

  Notice({
    this.id,
    required this.title,
    required this.description,
    required this.publishedAt,
    required this.endDate,
    required this.attachments,
  });

  factory Notice.fromMap(Map<String, dynamic> map, String id) {
    return Notice(
      id: id,
      title: map['title'],
      description: map['description'],
      publishedAt: (map['publishedAt'] as Timestamp).toDate(),
      endDate: (map['endDate'] as Timestamp).toDate(),
      attachments: List<String>.from(map['attachments'] ?? []),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'publishedAt': publishedAt,
      'endDate': endDate,
      'attachments': attachments,
    };
  }

  String toJson() {
    return '''
    {
      "id": "$id",
      "title": "$title",
      "description": "$description",
      "publishedAt": "${publishedAt.toString()}",
      "endDate": "${endDate.toString()}",
      "attachments": ${jsonEncode(attachments)}
    }
    ''';
  }

  factory Notice.fromJson(String source) {
    return Notice.fromMap(jsonDecode(source), '');
  }
}
