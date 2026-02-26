import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:thexamshun/model/model.dart';

class ProfileProvider with ChangeNotifier {
  List<ProfileCategory> _users = [];
  bool _isLoading = false;

  List<ProfileCategory> get users => _users;
  bool get isLoading => _isLoading;

  Future<void> fetchUsers() async {
    _isLoading = true;
    notifyListeners();

    final url = Uri.parse('https://dummyjson.com/users');

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> userList = data['users'];
        _users = userList.map((item) => ProfileCategory.fromJson(item)).toList();
      } else {
        print('Failed to load users: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching users: $e');
    }

    _isLoading = false;
    notifyListeners();
  }
}
