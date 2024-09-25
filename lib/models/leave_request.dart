class LeaveRequest {
  final String? id;
  final String employeeId;
  final String leaveType;
  final DateTime startDate;
  final DateTime endDate;
  final String reason;
  final String? attachmentName;
  String status;
  String? attachmentUrl;

  LeaveRequest({
    this.id,
    required this.employeeId,
    required this.leaveType,
    required this.startDate,
    required this.endDate,
    required this.status,
    required this.reason,
    this.attachmentName,
    this.attachmentUrl,
  });

  factory LeaveRequest.fromMap(Map<String, dynamic> map,String id) {
    return LeaveRequest(
      id: id,
      employeeId: map['employeeId'],
      leaveType: map['leaveType'],
      startDate: map['startDate'].toDate(),
      endDate: map['endDate'].toDate(),
      status: map['status'],
      reason: map['reason'],
      attachmentName: map['attachment'],
      attachmentUrl: map['attachmentUrl'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'employeeId': employeeId,
      'leaveType': leaveType,
      'startDate': startDate,
      'endDate': endDate,
      'status': status,
      'reason': reason,
      'attachment': attachmentName,
      'attachmentUrl': attachmentUrl,
    };
  }
}