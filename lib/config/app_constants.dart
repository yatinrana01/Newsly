/// App Constants - Centralized configuration
class AppConstants {
  // API Configuration
  static const String baseUrl = "https://newsapi.org/v2";
  static const int apiTimeout = 15; // seconds
  static const int pageSize = 20;

  // Animation Durations
  static const Duration shortAnimationDuration = Duration(milliseconds: 200);
  static const Duration mediumAnimationDuration = Duration(milliseconds: 300);
  static const Duration longAnimationDuration = Duration(milliseconds: 350);

  // Widget Configuration
  static const double defaultBorderRadius = 16.0;
  static const double smallBorderRadius = 12.0;
  static const double largeBorderRadius = 20.0;

  // Padding & Spacing
  static const double paddingXSmall = 4.0;
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 12.0;
  static const double paddingLarge = 16.0;
  static const double paddingXLarge = 20.0;

  // Image Configuration
  static const double imageHeightSmall = 120.0;
  static const double imageHeightMedium = 180.0;
  static const double imageHeightLarge = 300.0;

  // Glass Morphism Configuration
  static const double glassmorphicBlurAmount = 10.0;
  static const double glassmorphicOpacity = 0.08;

  // Performance
  static const int imageCacheSize = 1000; // Max number of images to cache
  static const int maxArticlesCached = 100;

  // Text Sizes
  static const double fontSizeSmall = 12.0;
  static const double fontSizeMedium = 14.0;
  static const double fontSizeLarge = 16.0;
  static const double fontSizeXLarge = 18.0;
  static const double fontSizeTitle = 24.0;
  static const double fontSizeDisplayTitle = 28.0;

  // Error Messages
  static const String errorNoInternet = 'No internet connection. Please check your network.';
  static const String errorTimeout = 'Request timeout. Try again later.';
  static const String errorLoadFailed = 'Failed to load articles. Please try again.';
  static const String errorInvalidKey = 'Invalid API key. Please check configuration.';
  static const String errorRateLimit = 'Too many requests. Please try again later.';

  // Success Messages
  static const String successThemeChanged = 'Theme changed successfully';
  static const String successArticleShared = 'Article shared successfully';
}
