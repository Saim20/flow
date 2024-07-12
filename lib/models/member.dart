class Member {
  String name;
  String email;
  String id;

  Member({
    required this.email,
    required this.name,
    required this.id,
  });

  factory Member.fromMap(Map<String, dynamic> map,String id) {
    return Member(
      email: map['email'],
      name: map['full_name'],
      id: id,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'full_name': name,
      'id': id,
    };
  }
}