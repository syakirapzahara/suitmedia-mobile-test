import 'package:flutter_test/flutter_test.dart';
import 'package:suitmedia_mobile_test/models/user_model.dart';
import 'package:suitmedia_mobile_test/providers/user_list_provider.dart';
import 'package:suitmedia_mobile_test/services/user_api_service.dart';

class _FakeUserApiService extends UserApiService {
  _FakeUserApiService({
    this.responsesByPage = const {},
    this.shouldThrow = false,
  });

  final Map<int, UserResponseModel> responsesByPage;
  final bool shouldThrow;
  final List<int> requestedPages = [];

  @override
  Future<UserResponseModel> fetchUsers({
    required int page,
    int perPage = 10,
  }) async {
    requestedPages.add(page);
    if (shouldThrow) {
      throw Exception('Network error');
    }

    return responsesByPage[page] ??
        UserResponseModel(
          page: page,
          perPage: perPage,
          total: 0,
          totalPages: 1,
          users: const [],
        );
  }
}

void main() {
  const user1 = UserModel(
    id: 1,
    email: 'george.bluth@reqres.in',
    firstName: 'George',
    lastName: 'Bluth',
    avatar: '',
  );
  const user2 = UserModel(
    id: 2,
    email: 'janet.weaver@reqres.in',
    firstName: 'Janet',
    lastName: 'Weaver',
    avatar: '',
  );

  group('UserListProvider', () {
    test('loads initial page, loads next page, and stops at totalPages', () async {
      final fakeApi = _FakeUserApiService(
        responsesByPage: {
          1: const UserResponseModel(
            page: 1,
            perPage: 1,
            total: 2,
            totalPages: 2,
            users: [user1],
          ),
          2: const UserResponseModel(
            page: 2,
            perPage: 1,
            total: 2,
            totalPages: 2,
            users: [user2],
          ),
        },
      );

      final provider = UserListProvider(apiService: fakeApi);

      await provider.fetchInitialUsers();
      expect(provider.users.length, 1);
      expect(provider.users.first.fullName, 'George Bluth');
      expect(provider.hasMore, isTrue);

      await provider.loadMoreUsers();
      expect(provider.users.length, 2);
      expect(provider.users.last.fullName, 'Janet Weaver');
      expect(provider.hasMore, isFalse);

      // Should not request page 3 when hasMore is false
      await provider.loadMoreUsers();
      expect(fakeApi.requestedPages, [1, 2]);
    });

    test('refreshUsers resets list back to page 1', () async {
      final fakeApi = _FakeUserApiService(
        responsesByPage: {
          1: const UserResponseModel(
            page: 1,
            perPage: 1,
            total: 2,
            totalPages: 2,
            users: [user1],
          ),
          2: const UserResponseModel(
            page: 2,
            perPage: 1,
            total: 2,
            totalPages: 2,
            users: [user2],
          ),
        },
      );

      final provider = UserListProvider(apiService: fakeApi);
      await provider.fetchInitialUsers();
      await provider.loadMoreUsers();
      expect(provider.users.length, 2);

      await provider.refreshUsers();
      expect(provider.currentPage, 1);
      expect(provider.users.length, 1);
      expect(provider.users.first.fullName, 'George Bluth');
    });

    test('handles empty state cleanly', () async {
      final fakeApi = _FakeUserApiService();
      final provider = UserListProvider(apiService: fakeApi);

      await provider.fetchInitialUsers();
      expect(provider.users, isEmpty);
      expect(provider.errorMessage, isNull);
    });

    test('captures error message when API fails', () async {
      final fakeApi = _FakeUserApiService(shouldThrow: true);
      final provider = UserListProvider(apiService: fakeApi);

      await provider.fetchInitialUsers();
      expect(provider.users, isEmpty);
      expect(provider.errorMessage, 'Network error');
    });
  });
}
