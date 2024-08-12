import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:third_eye/models/features.dart';

class UpUser {
  String role;
  String email;
  String fullname;
  String uid;
  Map<Features, bool>? features;
  String? company;
  String? phoneNumber;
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
  });

  factory UpUser.fromMap(Map<String, dynamic> map,String uid) {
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
            : NetworkImage(
                map['profile_picture_url'],
              ) as ImageProvider,
        features: features,
      );
    } catch (e) {
      rethrow;
    }
  }
}
