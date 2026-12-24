import 'dart:convert';

import 'package:http/http.dart' as http;

import '../core/constants/api_constants.dart';
import '../models/user_model.dart';

class UserApiService {
  UserApiService({
    http.Client? client,
    String? apiKey,
  })  : _client = client ?? http.Client(),
        _apiKey = apiKey ?? ApiConstants.apiKey;

  final http.Client _client;
  final String _apiKey;

  Future<UserResponseModel> fetchUsers({
    required int page,
    int perPage = ApiConstants.defaultPerPage,
  }) async {
    final uri = Uri.parse('${ApiConstants.baseUrl}${ApiConstants.usersEndpoint}')
        .replace(
      queryParameters: {
        'page': page.toString(),
        'per_page': perPage.toString(),
      },
    );

    final headers = <String, String>{
      'Accept': 'application/json',
      if (_apiKey.isNotEmpty) 'x-api-key': _apiKey,
    };

    final response = await _client
        .get(uri, headers: headers)
        .timeout(const Duration(seconds: 15));

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body) as Map<String, dynamic>;
      return UserResponseModel.fromJson(decoded);
    }

    if (response.statusCode == 401 || response.statusCode == 403) {
      throw Exception(
        'API key invalid or missing. Please configure REQRES_API_KEY in .env',
      );
    }

    throw Exception('Failed to load users (HTTP ${response.statusCode})');
  }
}
