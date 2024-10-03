class CheckIn {
  String uid;
  DateTime checkInTime;
  DateTime date;
  double latitude;
  double longitude;
  String site;
  double distance;
  String? address;

  CheckIn({
    required this.uid,
    required this.checkInTime,
    required this.latitude,
    required this.longitude,
    required this.date,
    required this.site,
    required this.distance,
    this.address,
  });

  factory CheckIn.fromMap(Map<String, dynamic> data) {
    return CheckIn(
      uid: data['uid'],
      date: data['date'].toDate(),
      checkInTime: data['checkInTime'].toDate(),
      latitude: data['latitude'],
      longitude: data['longitude'],
      site: data['site'],
      distance: data['distance'],
      address: data['address'],
    );
  }
}
