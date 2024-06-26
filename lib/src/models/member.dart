class Member {
  String name;
  String email;
  String id;

  Member({
    required this.email,
    required this.name,
    required this.id,
  });

  factory Member.fromMap(Map<String, dynamic> map) {
    return Member(
      email: map['email'],
      name: map['full_name'],
      id: map['id'],
    );
  }
}