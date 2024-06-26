import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:third_eye/src/models/features.dart';

class UpUser {
  String role;
  String email;
  String fullname;
  Map<Features, bool>? features;
  String? company;
  String? phoneNumber;
  ImageProvider profilePicture;

  UpUser({
    required this.role,
    required this.email,
    required this.fullname,
    required this.profilePicture,
    this.features,
    this.company,
    this.phoneNumber,
  });

  factory UpUser.fromMap(Map<String, dynamic> map) {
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
        profilePicture: map['profile_picture_url'] == null
            ? const AssetImage('assets/images/default_user.png')
                as ImageProvider
            : CachedNetworkImageProvider(
                map['profile_picture_url'],
              ),
        features: features,
      );
    } catch (e) {
      rethrow;
    }
  }
}
