import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;

class DatabaseService {
  // static const _uriString =
  // "mongodb+srv://dbUser:vpSfYjrbhBiTHZME@cluster0.x45ogqj.mongodb.net/upturn?retryWrites=true&w=majority&appName=Cluster0";
  // static const String webConnectionUrl = 'http://localhost:3000/';
  static const String webConnectionUrl = 'https://upturn-mongo.onrender.com/';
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

  Future<void> createUser({
    required String email,
    required String fullName,
    required String? phoneNumber,
    String? profilePictureUrl,
  }) async {
    try {
      final reqBody = {
        'email': email,
        'full_name': fullName,
        'phone_number': phoneNumber,
        'profile_picture_url': profilePictureUrl,
      };
      http.Response response =
          await _postRequest('createuser', reqBody, headers);
      if (response.statusCode == 200) {
        return;
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String, dynamic>?> getUser(String email) async {
    try {
      final reqBody = {
        'email': email,
      };
      http.Response response = await _postRequest('getuser', reqBody, headers);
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

  Future<void> updateUser({
    required String email,
    required String fullName,
    required String? phoneNumber,
    String? profilePictureUrl,
  }) async {
    try {
      final reqBody = {
        'email': email,
        'full_name': fullName,
        'phone_number': phoneNumber,
        'profile_picture_url': profilePictureUrl,
      };
      http.Response response =
          await _postRequest('updateuser', reqBody, headers);
      if (response.statusCode == 200) {
        return;
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<List<dynamic>> getSheets() async {
    try {
      http.Response response = await _postRequest('getsheets', {}, headers);
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return [];
    } catch (e) {
      log(e.toString());
      rethrow;
    }
  }

  Future<List<dynamic>> getTables() async {
    try {
      http.Response response = await _postRequest('gettables', {}, headers);
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return [];
    } catch (e) {
      log(e.toString());
      rethrow;
    }
  }

  Future<Map<String, dynamic>?> getReport({
    required String name,
    required String month,
  }) async {
    try {
      final reqBody = {
        'name': name,
        'month': month,
      };
      http.Response response =
          await _postRequest('getreport', reqBody, headers);
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }
}
