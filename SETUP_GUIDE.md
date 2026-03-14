# QuickNews - Flutter News App

A modern, high-performance news application for India built with Flutter. Features India news feeds, push notifications, glass morphism UI, and GetX state management.

## 🌟 Features

- 📰 **India News Feed**: Real-time news from India
- 🔔 **Push Notifications**: Get alerts for breaking news
- 🎨 **Glass Morphism UI**: Modern frosted glass design with black theme
- 🚀 **High Performance**: Optimized for speed with image caching and lazy loading
- 📱 **Smooth Animations**: Hero transitions and page animations
- 🔍 **Search & Filter**: Find news by category or keyword
- 🏗️ **Clean Architecture**: GetX + MVC pattern for maintainability
- 📱 **Cross-Platform**: Works on Android and iOS

## 📋 Requirements

- Flutter SDK: `^3.8.1`
- Dart SDK: Latest
- Android SDK or Xcode (for iOS)
- News API Key: https://newsapi.org

## 🛠️ Installation

### 1. Clone the Repository
```bash
git clone https://github.com/yourusername/flutter_api.git
cd flutter_api
```

### 2. Install Dependencies
```bash
flutter pub get
```

### 3. Setup Environment Variables
Create a `.env` file in the project root and add your API key:
```env
NEWS_API_KEY=your_newsapi_key_here
```

**Get your API key:**
1. Visit https://newsapi.org
2. Sign up for a free account
3. Copy your API key
4. Add it to `.env` file

### 4. Firebase Setup (Optional - for Push Notifications)

**Android:**
1. Go to Firebase Console
2. Create a new project or use existing one
3. Add Android app to Firebase
4. Download `google-services.json`
5. Place it in `android/app/`

**iOS:**
1. In Firebase Console, add iOS app
2. Download `GoogleService-Info.plist`
3. Add to Xcode project in `ios/Runner/`

### 5. Run the App
```bash
# Debug mode
flutter run

# Release mode
flutter run --release

# Specific device
flutter run -d <device_id>
```

## 🏗️ Project Structure

```
lib/
├── controllers/          # GetX controllers (business logic)
├── models/              # Data models
├── services/            # API and notification services
├── views/               # UI screens
├── widgets/             # Reusable components
├── utils/               # Helper functions
└── main.dart           # App entry point
```

## 🎯 Usage

### Load Top Headlines
The app automatically loads the latest news from India on startup.

### Search Articles
Use the search bar to find specific news articles.

### Filter by Category
Click category chips to filter news by:
- General
- Business
- Technology
- Sports
- Entertainment
- Health

### Infinite Scroll
Scroll down to load more articles (20 articles per page).

### Pull to Refresh
Pull down on the news list to refresh.

### Read Full Article
Tap on any article card to see full details and read the complete article.

## 📱 Architecture

### GetX + MVC Pattern

**Models** (`lib/models/`)
- Represent data structure
- JSON serialization/deserialization

**Controllers** (`lib/controllers/`)
- Manage app state with GetX
- Handle business logic
- Load articles, search, filter

**Views** (`lib/views/`)
- UI screens
- Reactive updates with Obx
- User interactions

**Services** (`lib/services/`)
- API calls to NewsAPI
- Firebase push notifications
- Local notifications

**Widgets** (`lib/widgets/`)
- Reusable UI components
- Glass morphism effects
- Article cards with animations

## 🔧 Configuration

### News API
- Default country: `India (in)`
- Default page size: 20 articles
- API timeout: 15 seconds
- Search enabled: Yes

### Notifications
- FCM enabled for push notifications
- Local notifications as fallback
- Topic-based subscriptions

### Theme
- Black minimal theme
- Glass morphism effects
- Smooth animations
- Dark mode only

## 🚀 Build & Release

### Android APK
```bash
flutter build apk --release
```

### Android App Bundle
```bash
flutter build appbundle --release
```

### iOS
```bash
flutter build ios --release
```

## 📝 API Integration

The app uses **NewsAPI.org** for news data.

**Base URL:** `https://newsapi.org/v2`

**Endpoints Used:**
- `/top-headlines` - Get latest news
- `/everything` - Search articles

**Features:**
- Automatic error handling
- Request timeout management
- Rate limit information
- API key validation

## 🔐 Security

- API key stored in `.env` (not in code)
- HTTPS for all requests
- Firebase security rules
- Proper permission handling
- No sensitive data in logs

## 🐛 Troubleshooting

### "NEWS_API_KEY not found"
- Ensure `.env` file exists in project root
- Check API key is correct
- Run `flutter pub get` again

### Images not loading
- Check internet connection
- Verify image URLs are valid
- Clear app cache: `flutter clean`

### Notifications not working
- Ensure Firebase is configured
- Check notification permissions
- Verify FCM token is generated

### Build errors
```bash
flutter clean
flutter pub get
flutter pub upgrade
```

## 📊 Performance Tips

1. **Clear Cache**: Run `flutter clean` periodically
2. **Update Dependencies**: Keep packages updated
3. **Use Release Build**: For better performance testing
4. **Monitor Memory**: Use DevTools profiler

## 🤝 Contributing

Contributions are welcome! To contribute:

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Commit with clear messages
5. Push to GitHub
6. Create a Pull Request

## 📄 License

This project is open source and available under the MIT License.

## 📞 Support

- 📧 Email: support@quicknews.app
- 🐛 Report bugs: GitHub Issues
- 💬 Discussions: GitHub Discussions

## 🙏 Acknowledgments

- [Flutter](https://flutter.dev) - Framework
- [GetX](https://github.com/jonataslaw/getx) - State management
- [NewsAPI](https://newsapi.org) - News data
- [Firebase](https://firebase.google.com) - Push notifications

## 📈 Roadmap

- [ ] Offline reading with Hive
- [ ] User favorites/bookmarks
- [ ] Theme customization
- [ ] Multiple news sources
- [ ] Advanced search filters
- [ ] Reading statistics
- [ ] Dark/Light theme toggle

---

**Version:** 1.0.0+1  
**Last Updated:** March 14, 2026  
**Status:** ✅ Production Ready

**Happy Reading! 📰**
