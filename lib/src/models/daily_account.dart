class AccountRecord {
  String title;
  String target;
  String amount;
  DateTime date;

  AccountRecord({
    required this.title,
    required this.target,
    required this.amount,
    required this.date,
  });

  AccountRecord.fromJson(Map<String, dynamic> json)
      : title = json['title'],
        target = json['target'],
        amount = json['amount'],
        date = DateTime.parse(json['date']);
}
