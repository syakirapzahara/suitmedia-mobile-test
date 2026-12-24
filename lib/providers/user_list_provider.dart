import 'package:flutter/foundation.dart';

import '../core/constants/api_constants.dart';
import '../models/user_model.dart';
import '../services/user_api_service.dart';

class UserListProvider extends ChangeNotifier {
  UserListProvider({UserApiService? apiService})
      : _apiService = apiService ?? UserApiService();

  final UserApiService _apiService;

  final List<UserModel> _users = [];
  int _currentPage = 1;
  int _totalPages = 1;
  bool _isLoading = false;
  bool _isLoadingMore = false;
  bool _hasInitialized = false;
  String? _errorMessage;

  List<UserModel> get users => List.unmodifiable(_users);
  int get currentPage => _currentPage;
  bool get isLoading => _isLoading;
  bool get isLoadingMore => _isLoadingMore;
  bool get hasInitialized => _hasInitialized;
  bool get hasMore => _currentPage < _totalPages;
  String? get errorMessage => _errorMessage;

  Future<void> fetchInitialUsers() async {
    if (_isLoading) return;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await _apiService.fetchUsers(
        page: 1,
        perPage: ApiConstants.defaultPerPage,
      );

      _users
        ..clear()
        ..addAll(response.users);
      _currentPage = response.page;
      _totalPages = response.totalPages;
      _hasInitialized = true;
    } catch (error) {
      _errorMessage = _formatError(error);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refreshUsers() async {
    if (_isLoading) return;

    _errorMessage = null;

    try {
      final response = await _apiService.fetchUsers(
        page: 1,
        perPage: ApiConstants.defaultPerPage,
      );

      _users
        ..clear()
        ..addAll(response.users);
      _currentPage = response.page;
      _totalPages = response.totalPages;
      _hasInitialized = true;
    } catch (error) {
      _errorMessage = _formatError(error);
    } finally {
      notifyListeners();
    }
  }

  Future<void> loadMoreUsers() async {
    if (_isLoading || _isLoadingMore || !hasMore) return;

    _isLoadingMore = true;
    notifyListeners();

    try {
      final nextPage = _currentPage + 1;
      final response = await _apiService.fetchUsers(
        page: nextPage,
        perPage: ApiConstants.defaultPerPage,
      );

      _users.addAll(response.users);
      _currentPage = response.page;
      _totalPages = response.totalPages;
    } catch (error) {
      _errorMessage = _formatError(error);
    } finally {
      _isLoadingMore = false;
      notifyListeners();
    }
  }

  String _formatError(Object error) {
    final text = error.toString();
    if (text.startsWith('Exception: ')) {
      return text.substring('Exception: '.length);
    }
    return 'Unable to load users. Please check your internet connection.';
  }
}
