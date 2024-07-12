class SalesEntry {
  int id;
  DateTime day;
  int orders;
  int grossSales;
  double discounts;
  double returns;
  double netSales;
  int shipping;
  int duties;
  int additionalFees;
  double taxes;
  double totalSales;

  SalesEntry({
    required this.id,
    required this.day,
    required this.orders,
    required this.grossSales,
    required this.discounts,
    required this.returns,
    required this.netSales,
    required this.shipping,
    required this.duties,
    required this.additionalFees,
    required this.taxes,
    required this.totalSales,
  });

  factory SalesEntry.fromMap(Map<String,dynamic> map){
    List<String> date = map['day'].split('/');
    DateTime day = DateTime(int.parse(date[2]), int.parse(date[0]), int.parse(date[1]));
    return SalesEntry(
      id: map['id'],
      day: day,
      orders: map['orders'],
      grossSales: map['gross_sales'],
      discounts: double.parse(map['discounts'].toString()),
      returns: double.parse(map['returns'].toString()),
      netSales: double.parse(map['net_sales'].toString()),
      shipping: map['shipping'],
      duties: map['duties'],
      additionalFees: map['additional_fees'],
      taxes: double.parse(map['taxes'].toString()),
      totalSales: double.parse(map['total_sales'].toString()),
    );
  }
}
