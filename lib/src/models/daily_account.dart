class AccountRecord {
  String title;
  String description;
  String amount;
  DateTime date;

  AccountRecord({
    required this.title,
    required this.description,
    required this.amount,
    required this.date,
  });

  AccountRecord.fromJson(Map<String, dynamic> json)
      : title = json['title'],
        description = json['description'],
        amount = json['amount'],
        date = DateTime.parse(json['date']);
}
