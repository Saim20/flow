import 'dart:convert';

class Education {
  String degree;
  String institution;
  DateTime from;
  DateTime to;
  double gpa;

  Education({
    required this.degree,
    required this.institution,
    required this.from,
    required this.to,
    required this.gpa,
  });

  factory Education.fromMap(Map<String, dynamic> map) {
    return Education(
      degree: map['degree'],
      institution: map['institution'],
      from: DateTime.parse(map['from']),
      to: DateTime.parse(map['to']),
      gpa: map['gpa'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'degree': degree,
      'institution': institution,
      'from': from,
      'to': to,
      'gpa': gpa,
    };
  }

  String toJson() {
    final data = toMap();
    data['from'] = from.toIso8601String();
    data['to'] = to.toIso8601String();
    return jsonEncode(data);
  }

  factory Education.fromJson(String source) {
    Map<String, dynamic> map = jsonDecode(source);
    return Education.fromMap(map);
  }
}
