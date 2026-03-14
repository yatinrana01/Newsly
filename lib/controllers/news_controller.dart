import 'package:get/get.dart';
import '../models/article.dart';
import '../services/news_api_service.dart';

class NewsController extends GetxController {
  final NewsApiService _newsApiService = NewsApiService();

  // Observables
  final RxList<Article> articles = <Article>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool hasError = false.obs;
  final RxString errorMessage = ''.obs;
  final RxInt currentPage = 1.obs;
  final RxString selectedCategory = 'general'.obs;

  // Pagination
  static const int pageSize = 20;
  bool hasMoreArticles = true;

  @override
  void onInit() {
    super.onInit();
    loadTopHeadlines();
  }

  Future<void> loadTopHeadlines({bool refresh = false}) async {
    try {
      if (refresh) {
        articles.clear();
        currentPage.value = 1;
        hasMoreArticles = true;
      }

      isLoading.value = true;
      hasError.value = false;
      errorMessage.value = '';

      final newArticles = await _newsApiService.getTopHeadlines(
        country: 'us',
        page: currentPage.value,
        pageSize: pageSize,
        category: selectedCategory.value == 'general' ? null : selectedCategory.value,
      );

      if (newArticles.isEmpty && currentPage.value == 1) {
        hasError.value = true;
        errorMessage.value = 'No articles found. Try again later.';
      } else {
        articles.addAll(newArticles);
        if (newArticles.length < pageSize) {
          hasMoreArticles = false;
        }
        currentPage.value++;
      }
    } catch (e) {
      print('DEBUG: Exception in loadTopHeadlines: $e');
      hasError.value = true;
      errorMessage.value = 'Error: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> refreshArticles() async {
    await loadTopHeadlines(refresh: true);
  }

  Future<void> loadMoreArticles() async {
    if (hasMoreArticles && !isLoading.value) {
      await loadTopHeadlines();
    }
  }

  void changeCategory(String category) {
    selectedCategory.value = category;
    loadTopHeadlines(refresh: true);
  }

  Future<void> searchArticles(String query) async {
    try {
      isLoading.value = true;
      hasError.value = false;
      errorMessage.value = '';
      articles.clear();

      final searchResults = await _newsApiService.searchArticles(
        query: query,
        pageSize: pageSize,
      );

      if (searchResults.isEmpty) {
        hasError.value = true;
        errorMessage.value = 'No articles found for "$query"';
      } else {
        articles.addAll(searchResults);
      }
    } catch (e) {
      hasError.value = true;
      errorMessage.value = 'Search error: ${e.toString()}';
    } finally {
      isLoading.value = false;
    }
  }
}
