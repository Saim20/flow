class CheckIn {
  String uid;
  String type;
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
    this.type = 'checkIn',
  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'date': date,
      'checkInTime': checkInTime,
      'latitude': latitude,
      'longitude': longitude,
      'site': site,
      'distance': distance,
      'address': address,
      'type': type,
    };
  }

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
      type: data['type'],
    );
  }
}
