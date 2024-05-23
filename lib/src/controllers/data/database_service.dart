import 'dart:convert';
import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:mongo_dart/mongo_dart.dart';
import 'package:http/http.dart' as http;

class DatabaseService {
  late Db _db;
  static const _uriString =
      "mongodb+srv://dbUser:vpSfYjrbhBiTHZME@cluster0.x45ogqj.mongodb.net/upturn?retryWrites=true&w=majority&appName=Cluster0";
  static const String webConnectionUrl = 'http://localhost:3000/';
  static const Map<String, String> headers = {
    'Content-Type': 'application/json',
  };

  Future<http.Response> _postRequest(String api, Map<String, dynamic> body,
      Map<String, String> headers) async {
    log(jsonEncode(body));
    final response = await http.post(Uri.parse("$webConnectionUrl$api"),
        headers: headers, body: jsonEncode(body));

    return response;
  }

  Future<void> initDatabase() async {
    if (!kIsWeb) {
      try {
        _db = await Db.create(_uriString);
        await _db.open();
        log('Database initialized');
      } on Exception catch (e) {
        log(e.toString());
      }
    }
  }

  Future<void> createUser({
    required String email,
    required String fullName,
    required String? phoneNumber,
    required String id,
    String? profilePictureUrl,
  }) async {
    try {
      _db.collection('users').insert({
        '_id': id,
        'email': email,
        'full_name': fullName,
        'phone_number': phoneNumber,
        'profile_picture_url': profilePictureUrl,
      });
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>?> getUser(String email) async {
    if (kIsWeb) {
      try {
        final reqBody = {
          'email': email,
        };
        http.Response response =
            await _postRequest('getuser', reqBody, headers);
        if (response.statusCode == 200) {
          log(response.body);
          return jsonDecode(response.body);
        }
        return null;
      } catch (e) {
        log(e.toString());
        rethrow;
      }
    }
    try {
      var user = _db.collection('users').findOne(where.eq('email', email));
      return user;
    } catch (e) {
      rethrow;
    }
  }

  Future<void> updateUser({
    required String email,
    required String fullName,
    required String? phoneNumber,
    required String id,
    String? profilePictureUrl,
  }) async {
    if (kIsWeb) {
      try {
        http.Response response =
            await http.post(Uri.parse('${webConnectionUrl}updateuser'), body: {
          'email': email,
          'full_name': fullName,
          'phone_number': phoneNumber,
          'id': id,
          'profile_picture_url': profilePictureUrl,
        });
        if (response.statusCode == 200) {
          return;
        }
      } catch (e) {
        rethrow;
      }
    }
    try {
      _db.collection('users').update(
        where.eq('email', email),
        {
          '_id': id,
          'email': email,
          'full_name': fullName,
          'phone_number': phoneNumber,
          'profile_picture_url': profilePictureUrl,
        },
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<void> deleteUser(String email) async {
    try {
      _db.collection('users').remove(where.eq('email', email));
    } catch (e) {
      rethrow;
    }
  }

  Future<List<Map<String, dynamic>>> getSheets() async {
    try {
      var result = _db.collection('sheets').find();
      return await result.toList();
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>?> getReport({
    required String name,
    required String month,
  }) async {
    try {
      var result = await _db
          .collection('reports')
          .findOne(where.eq('name', name).eq('month', month));
      return result;
    } catch (e) {
      rethrow;
    }
  }
}
