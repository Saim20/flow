import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class UpUser {
  String id;
  String fullname;
  String email;
  String? phoneNumber;
  ImageProvider profilePicture;

  UpUser({
    required this.fullname,
    required this.email,
    required this.id,
    required this.profilePicture,
    this.phoneNumber,
  });

  factory UpUser.fromMap(Map<String, dynamic> map) {
    return UpUser(
      id: map['_id'],
      fullname: map['full_name'],
      email: map['email'],
      phoneNumber: map['phone_number'],
      profilePicture: map['profile_picture_url'] == null
          ? const AssetImage('assets/images/default_user.png') as ImageProvider
          : CachedNetworkImageProvider(
              map['profile_picture_url'],
            ),
    );
  }
}
