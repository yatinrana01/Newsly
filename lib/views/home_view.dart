import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/news_controller.dart';
import '../widgets/article_card.dart';
import '../widgets/glassmorphic_widgets.dart';
import 'article_detail_screen.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final NewsController newsController = Get.put(NewsController());
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 500) {
      newsController.loadMoreArticles();
    }
  }

  void _handleSearch(String query) {
    if (query.isEmpty) {
      setState(() => _isSearching = false);
      newsController.loadTopHeadlines(refresh: true);
    } else {
      setState(() => _isSearching = true);
      newsController.searchArticles(query);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Text(
          'QuickNews',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Search Bar
            Padding(
              padding: const EdgeInsets.all(16),
              child: GlassmorphicSearchBar(
                controller: _searchController,
                onChanged: _handleSearch,
                hintText: 'Search India news...',
              ),
            ),
            // Category Filter (if not searching)
            if (!_isSearching)
              SizedBox(
                height: 50,
                child: Obx(
                  () => ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    children: [
                      _buildCategoryChip(
                        'All',
                        newsController.selectedCategory.value == 'general',
                        () => newsController.changeCategory('general'),
                      ),
                      _buildCategoryChip(
                        'Business',
                        newsController.selectedCategory.value == 'business',
                        () => newsController.changeCategory('business'),
                      ),
                      _buildCategoryChip(
                        'Technology',
                        newsController.selectedCategory.value == 'technology',
                        () => newsController.changeCategory('technology'),
                      ),
                      _buildCategoryChip(
                        'Sports',
                        newsController.selectedCategory.value == 'sports',
                        () => newsController.changeCategory('sports'),
                      ),
                      _buildCategoryChip(
                        'Entertainment',
                        newsController.selectedCategory.value == 'entertainment',
                        () => newsController.changeCategory('entertainment'),
                      ),
                      _buildCategoryChip(
                        'Health',
                        newsController.selectedCategory.value == 'health',
                        () => newsController.changeCategory('health'),
                      ),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 8),
            // Articles List
            Expanded(
              child: Obx(
                () {
                  if (newsController.isLoading.value &&
                      newsController.articles.isEmpty) {
                    return ListView.builder(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      itemCount: 6,
                      itemBuilder: (context, index) =>
                          const Padding(
                            padding: EdgeInsets.only(bottom: 12),
                            child: ArticleShimmer(),
                          ),
                    );
                  }

                  if (newsController.hasError.value) {
                    return RefreshIndicator(
                      onRefresh: () => newsController.refreshArticles(),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.error_outline,
                              color: Colors.white,
                              size: 64,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              newsController.errorMessage.value,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 24),
                            GlassmorphicButton(
                              label: 'Retry',
                              onPressed: () =>
                                  newsController.refreshArticles(),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  if (newsController.articles.isEmpty) {
                    return RefreshIndicator(
                      onRefresh: () => newsController.refreshArticles(),
                      child: const Center(
                        child: Text(
                          'No news available',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    );
                  }

                  return RefreshIndicator(
                    onRefresh: () => newsController.refreshArticles(),
                    child: ListView.builder(
                      controller: _scrollController,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      itemCount: newsController.articles.length +
                          (newsController.isLoading.value ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (index == newsController.articles.length) {
                          return const Padding(
                            padding: EdgeInsets.all(16),
                            child: CircularProgressIndicator(),
                          );
                        }

                        final article =
                            newsController.articles[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: ArticleCard(
                            article: article,
                            index: index,
                            onTap: () {
                              Get.to(
                                () => ArticleDetailScreen(
                                  article: article,
                                  tag: 'article_$index',
                                ),
                                transition: Transition.downToUp,
                              );
                            },
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryChip(String label, bool isSelected, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: isSelected ? Colors.blue.withOpacity(0.3) : Colors.grey[900],
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isSelected
                  ? Colors.blue.withOpacity(0.6)
                  : Colors.white.withOpacity(0.2),
              width: 1.5,
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.lightBlueAccent : Colors.white70,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
