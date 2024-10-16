class Stakeholder {
  String? id;
  String name;
  String description;
  String type;
  DateTime created;  

  Stakeholder({
    this.id,
    required this.name,
    required this.description,
    required this.type,
    required this.created,
  });
  
}
