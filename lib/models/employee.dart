import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flow/models/education.dart';

class Employee {
  String id;
  String? profilePictureUrl;
  DateTime updated;

  // * Basic Information
  String name;
  String email;
  String department;
  String? designation;
  String? employeeId;
  String? phone;
  String? jobStatus;
  DateTime? joiningDate;
  String? supervisorId;

  // * Personal Information
  DateTime? dateOfBirth;
  String? gender;
  String? religion;
  String? bloodGroup;
  String? maritalStatus;
  int? numberOfChildren;
  String? nid;
  String? permanentAddress;
  String? fathersName;
  String? mothersName;
  String? emergencyContactName;
  String? emergencyContactRelation;
  String? emergencyContactPhone;

  // * Educational Information
  List<Education> education = [];

  Employee({
    required this.email,
    required this.name,
    required this.id,
    required this.updated,
    this.department = 'Other',
    this.profilePictureUrl,
    this.designation,
    this.employeeId,
    this.phone,
    this.jobStatus,
    this.joiningDate,
    this.supervisorId,
    this.dateOfBirth,
    this.gender,
    this.religion,
    this.bloodGroup,
    this.maritalStatus,
    this.numberOfChildren,
    this.nid,
    this.permanentAddress,
    this.fathersName,
    this.mothersName,
    this.emergencyContactName,
    this.emergencyContactRelation,
    this.emergencyContactPhone,
    required this.education,
  });

  factory Employee.fromMap(Map<String, dynamic> map, String id) {
    List<Education> education = [];
    if (map['education'] != null) {
      education =
          (map['education'] as List).map((e) => Education.fromJson(e)).toList();
    }
    return Employee(
      updated: map['updated'] != null
          ? (map['updated'] as Timestamp).toDate()
          : DateTime.now(),
      email: map['email'],
      name: map['full_name'],
      department: map['department'] ?? 'Other',
      id: id,
      profilePictureUrl: map['profile_picture_url'],
      designation: map['designation'],
      employeeId: map['employee_id'],
      phone: map['phone'],
      jobStatus: map['job_status'],
      joiningDate: map['joining_date'] != null
          ? (map['joining_date'] as Timestamp).toDate()
          : null,
      supervisorId: map['supervisor_id'],
      dateOfBirth: map['date_of_birth'] != null
          ? (map['date_of_birth'] as Timestamp).toDate()
          : null,
      gender: map['gender'],
      religion: map['religion'],
      bloodGroup: map['blood_group'],
      maritalStatus: map['marital_status'],
      numberOfChildren: map['number_of_children'],
      nid: map['nid'],
      permanentAddress: map['permanent_address'],
      fathersName: map['fathers_name'],
      mothersName: map['mothers_name'],
      emergencyContactName: map['emergency_contact_name'],
      emergencyContactRelation: map['emergency_contact_relation'],
      emergencyContactPhone: map['emergency_contact_phone'],
      education: education,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'full_name': name,
      'id': id,
      'department': department,
      'profile_picture_url': profilePictureUrl,
      'designation': designation,
      'employee_id': employeeId,
      'phone': phone,
      'job_status': jobStatus,
      'joining_date': joiningDate,
      'supervisor_id': supervisorId,
      'date_of_birth': dateOfBirth,
      'gender': gender,
      'religion': religion,
      'blood_group': bloodGroup,
      'marital_status': maritalStatus,
      'number_of_children': numberOfChildren,
      'nid': nid,
      'permanent_address': permanentAddress,
      'fathers_name': fathersName,
      'mothers_name': mothersName,
      'emergency_contact_name': emergencyContactName,
      'emergency_contact_relation': emergencyContactRelation,
      'emergency_contact_phone': emergencyContactPhone,
      'education': education.map((e) => e.toJson()).toList(),
    };
  }

  String toJson() {
    final data = toMap();
    data['joining_date'] = joiningDate?.toIso8601String();
    data['date_of_birth'] = dateOfBirth?.toIso8601String();
    data['education'] = education.map((e) => e.toJson()).toList();
    return jsonEncode(data);
  }

  factory Employee.fromJson(String source) {
    Map<String, dynamic> map = jsonDecode(source);
    map['joining_date'] = map['joining_date'] == null
        ? null
        : Timestamp.fromDate(DateTime.parse(map['joining_date']));
    map['date_of_birth'] = map['date_of_birth'] == null
        ? null
        : Timestamp.fromDate(DateTime.parse(map['date_of_birth']));
    map['education'] = map['education'] == null
        ? []
        : (map['education'] as List).map((e) => Education.fromJson(e)).toList();
    return Employee.fromMap(map, map['id']);
  }
}
