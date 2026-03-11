import 'package:get/get.dart';
import '../../domain/entities/post_entity.dart';
import '../../domain/usecases/get_posts_usecase.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/errors/failures.dart';

enum PostsStatus { initial, loading, success, error }

class PostsController extends GetxController {
  final GetPostsUsecase _getPostsUsecase;

  PostsController(this._getPostsUsecase);

  final status = PostsStatus.initial.obs;
  final posts = <PostEntity>[].obs;
  final errorMessage = ''.obs;
  final isLoadingMore = false.obs;
  final hasReachedMax = false.obs;

  int _currentSkip = 0;

  @override
  void onInit() {
    super.onInit();
    fetchPosts();
  }

  Future<void> fetchPosts({bool refresh = false}) async {
    if (refresh) {
      _currentSkip = 0;
      posts.clear();
      hasReachedMax.value = false;
    }

    status.value = PostsStatus.loading;
    errorMessage.value = '';

    try {
      final result = await _getPostsUsecase(
        limit: AppConstants.pageLimit,
        skip: _currentSkip,
      );

      posts.addAll(result);
      _currentSkip += result.length;
      if (result.length < AppConstants.pageLimit) {
        hasReachedMax.value = true;
      }
      status.value = PostsStatus.success;
    } on NetworkFailure catch (e) {
      errorMessage.value = e.message;
      status.value = PostsStatus.error;
    } on ServerFailure catch (e) {
      errorMessage.value = e.message;
      status.value = PostsStatus.error;
    } catch (e) {
      errorMessage.value = 'Something went wrong. Please try again.';
      status.value = PostsStatus.error;
    }
  }

  Future<void> loadMore() async {
    if (isLoadingMore.value || hasReachedMax.value) return;

    isLoadingMore.value = true;

    try {
      final result = await _getPostsUsecase(
        limit: AppConstants.pageLimit,
        skip: _currentSkip,
      );

      posts.addAll(result);
      _currentSkip += result.length;
      if (result.length < AppConstants.pageLimit) {
        hasReachedMax.value = true;
      }
    } on NetworkFailure catch (e) {
      Get.snackbar('Network Error', e.message,
          snackPosition: SnackPosition.BOTTOM);
    } catch (e) {
      Get.snackbar('Error', 'Failed to load more posts.',
          snackPosition: SnackPosition.BOTTOM);
    } finally {
      isLoadingMore.value = false;
    }
  }
}
