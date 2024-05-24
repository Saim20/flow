import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class UpUser {
  String role;
  String email;
  String fullname;
  String? tier;
  String? company;
  String? phoneNumber;
  ImageProvider profilePicture;

  UpUser({
    required this.role,
    required this.email,
    required this.fullname,
    required this.profilePicture,
    this.tier,
    this.company,
    this.phoneNumber,
  });

  factory UpUser.fromMap(Map<String, dynamic> map) {
    return UpUser(
      fullname: map['full_name'],
      email: map['email'],
      role: map['role'],
      tier: map['tier'],
      company: map['company'],
      phoneNumber: map['phone_number'],
      profilePicture: map['profile_picture_url'] == null
          ? const AssetImage('assets/images/default_user.png') as ImageProvider
          : CachedNetworkImageProvider(
              map['profile_picture_url'],
            ),
    );
  }
}
