import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flow/models/features.dart';

class UpUser {
  String role;
  String email;
  String fullname;
  String uid;
  Map<Features, bool>? features;
  String? company;
  String? phoneNumber;
  String? address;
  String? department;
  String? designation;
  ImageProvider profilePicture;

  UpUser({
    required this.role,
    required this.email,
    required this.fullname,
    required this.profilePicture,
    required this.uid,
    this.features,
    this.company,
    this.phoneNumber,
    this.address,
    this.department,
    this.designation,
  });

  factory UpUser.fromMap(Map<String, dynamic> map, String uid) {
    try {
      Map<Features, bool> features = {};
      if (map['features'] != null) {
        for (var element in (map['features'] as List<int>)) {
          features[Features.values[element]] = true;
        }
      }

      return UpUser(
        fullname: map['full_name'],
        email: map['email'],
        role: map['role'] ?? 'user',
        company: map['company'],
        phoneNumber: map['phone_number'],
        uid: uid,
        profilePicture: map['profile_picture_url'] == null
            ? const AssetImage('assets/images/default_user.png')
                as ImageProvider
            : CachedNetworkImageProvider(
                map['profile_picture_url'],
              ) as ImageProvider,
        features: features,
        address: map['address'],
        department: map['department'],
        designation: map['designation'],
      );
    } catch (e) {
      rethrow;
    }
  }
}
