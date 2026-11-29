import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../models/item.dart';

// Android emulator uses 10.0.2.2 to reach the laptop's localhost.
// For a physical phone, change this to your computer's IP e.g. http://192.168.1.5:8000/api
const String baseUrl = 'http://10.0.2.2:8000/api';

class ApiException implements Exception {
  final String message;
  final Map<String, dynamic>? errors;

  ApiException(this.message, {this.errors});

  @override
  String toString() => message;
}

class ApiService {
  final Map<String, String> headers = {
    'Accept': 'application/json',
    'Content-Type': 'application/json',
  };

  Future<List<Item>> getItems() async {
    final response = await _send(() => http.get(Uri.parse('$baseUrl/items'), headers: headers));
    final body = jsonDecode(response.body);

    if (response.statusCode == 200) {
      final List data = body['data'];
      return data.map((e) => Item.fromJson(e)).toList();
    }
    throw ApiException(body['message'] ?? 'Failed to load items');
  }

  Future<Item> getItem(int id) async {
    final response = await _send(() => http.get(Uri.parse('$baseUrl/items/$id'), headers: headers));
    final body = jsonDecode(response.body);

    if (response.statusCode == 200) {
      return Item.fromJson(body['data']);
    }
    throw ApiException(body['message'] ?? 'Failed to load item');
  }

  Future<Item> createItem(String title, String description, String category) async {
    final response = await _send(() => http.post(
          Uri.parse('$baseUrl/items'),
          headers: headers,
          body: jsonEncode({
            'title': title,
            'description': description,
            'category': category,
          }),
        ));
    final body = jsonDecode(response.body);

    if (response.statusCode == 201) {
      return Item.fromJson(body['data']);
    }
    if (response.statusCode == 422) {
      throw ApiException(body['message'] ?? 'Validation failed', errors: body['errors']);
    }
    throw ApiException(body['message'] ?? 'Failed to create item');
  }

  // wraps the request so network problems give a readable message
  Future<http.Response> _send(Future<http.Response> Function() request) async {
    try {
      return await request().timeout(const Duration(seconds: 10));
    } on SocketException {
      throw ApiException('No connection to the server. Check that the API is running.');
    } on TimeoutException {
      throw ApiException('The request timed out. Please try again.');
    } on FormatException {
      throw ApiException('Received an invalid response from the server.');
    }
  }
}
