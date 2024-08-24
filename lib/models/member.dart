import 'dart:convert';

class Member {
  String name;
  String email;
  String id;
  String department;
  String? profilePictureUrl;

  Member({
    required this.email,
    required this.name,
    required this.id,
    this.department = 'Other',
    this.profilePictureUrl
  });

  factory Member.fromMap(Map<String, dynamic> map,String id) {
    return Member(
      email: map['email'],
      name: map['full_name'],
      department: map['department'] ?? 'Other',
      id: id,
      profilePictureUrl: map['profile_picture_url']
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'full_name': name,
      'id': id,
      'department': department,
      'profile_picture_url': profilePictureUrl
    };
  }

  String toJson(){
    return jsonEncode(toMap());
  }

  factory Member.fromJson(String source) {
    Map<String, dynamic> map = jsonDecode(source);
    return Member.fromMap(map, map['id']);
  }
}