import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import '../models/list_model.dart';
import '../networking/api_provider.dart';
import '../networking/base_response.dart';
import '../storage/storage_service.dart';

class ListRepository {
  ListRepository? listRepository;
  final Connectivity _connectivity = Connectivity();

  listBloc() {
    listRepository = ListRepository();
  }

  final ApiProvider _provider = ApiProvider();

  Future<BaseResponse> postList() async {
    final Response response = await _provider.call("GET", "posts", '');
    BaseResponse data = BaseResponse.fromJsonMap(response.data);
    return data;
  }

  Future<bool> _isConnected() async {
    try {
      final connectivityResult = await _connectivity.checkConnectivity();
      return !connectivityResult.contains(ConnectivityResult.none);
    } catch (e) {
      return false;
    }
  }

  Future<List<ListModel>> getPostsWithPagination({
    required int page,
    int limit = 10,
  }) async {
    try {
      final isConnected = await _isConnected();

      if (isConnected) {
        try {
          final Response response = await _provider.call("GET", "posts", '');

          if (response.statusCode == 200) {
            final List<dynamic> data = response.data;
            final allPosts = data
                .map((post) => ListModel.fromJson(post as Map<String, dynamic>))
                .toList();

            await StorageService.savePosts(allPosts);

            final startIndex = (page - 1) * limit;
            final endIndex = startIndex + limit;
            return allPosts.sublist(
              startIndex,
              endIndex > allPosts.length ? allPosts.length : endIndex,
            );
          }
          return [];
        } catch (e) {
          final cachedPosts = await StorageService.loadCachedPosts();
          if (cachedPosts.isNotEmpty) {
            final startIndex = (page - 1) * limit;
            final endIndex = startIndex + limit;
            return cachedPosts.sublist(
              startIndex,
              endIndex > cachedPosts.length ? cachedPosts.length : endIndex,
            );
          }
          rethrow;
        }
      } else {
        final cachedPosts = await StorageService.loadCachedPosts();
        if (cachedPosts.isNotEmpty) {
          final startIndex = (page - 1) * limit;
          final endIndex = startIndex + limit;
          return cachedPosts.sublist(
            startIndex,
            endIndex > cachedPosts.length ? cachedPosts.length : endIndex,
          );
        }
        return [];
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<List<ListModel>> getAllPostsOffline() async {
    try {
      return await StorageService.loadCachedPosts();
    } catch (e) {
      return [];
    }
  }
}
