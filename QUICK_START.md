# Quick Setup Checklist

## Before Running the App

- [ ] Environment installed: Flutter SDK (^3.8.1)
- [ ] Project dependencies installed: `flutter pub get`
- [ ] `.env` file created with `NEWS_API_KEY`
- [ ] Internet connection available

## Optional: Firebase Setup (for Push Notifications)

### Android
- [ ] Firebase project created at console.firebase.google.com
- [ ] Android app added to Firebase
- [ ] `google-services.json` downloaded
- [ ] `google-services.json` placed in `android/app/`

### iOS
- [ ] iOS app added to Firebase
- [ ] `GoogleService-Info.plist` downloaded
- [ ] `GoogleService-Info.plist` added to Xcode (ios/Runner/)
- [ ] CocoaPods updated: `cd ios && pod install`

## Running the App

### Terminal Commands
```bash
# Navigate to project
cd g:\YATIN\VS CODE\Flutter\Projects\project05\flutter_api

# Install/update dependencies
flutter pub get

# Run development version
flutter run

# Run release version (better performance)
flutter run --release
```

### Expected First Run
1. ✅ App loads with splash screen
2. ✅ Home screen shows "Loading articles..."
3. ✅ After 2-3 seconds, India news articles appear
4. ✅ Category buttons appear above articles
5. ✅ Search bar is functional

## Testing Features

### Test Search
1. Tap search bar
2. Type "PM Modi" or any news keyword
3. Articles should filter instantly

### Test Categories
1. Scroll up to see articles
2. Click "Business" or "Technology" chip
3. Articles should change to that category

### Test Article Detail
1. Tap any article card
2. Should slide up with smooth animation
3. Tap "Read Full Article" to open in browser

### Test Pull to Refresh
1. On home screen article list
2. Pull down (swipe down)
3. Articles should refresh

### Test Infinite Scroll
1. Scroll to bottom of article list
2. More articles automatically load
3. Loading indicator shows briefly

## Troubleshooting

### App Won't Start
```bash
flutter clean
flutter pub get
flutter run
```

### "NEWS_API_KEY not found"
1. Check `.env` file exists in project root
2. Verify format: `NEWS_API_KEY=your_key_here`
3. Run `flutter clean && flutter pub get`

### Images Not Loading
1. Check internet connection
2. Try `flutter run --release`
3. Check if image URLs are valid

### Slow Performance
- Use `flutter run --release` (50x faster)
- Clear app cache: Settings > Apps > QuickNews > Storage > Clear Cache
- Restart device

## File Locations for Reference

| File | Purpose |
|------|---------|
| [lib/main.dart](lib/main.dart) | App entry point |
| [lib/controllers/news_controller.dart](lib/controllers/news_controller.dart) | State management |
| [lib/services/news_api_service.dart](lib/services/news_api_service.dart) | API integration |
| [lib/views/home_view.dart](lib/views/home_view.dart) | Main news feed screen |
| [lib/widgets/glassmorphic_widgets.dart](lib/widgets/glassmorphic_widgets.dart) | Glass morphism UI |
| [.env](.env) | API key configuration |
| [pubspec.yaml](pubspec.yaml) | Dependencies |

## Useful Flutter Commands

```bash
# Check health
flutter doctor

# Get device list
flutter devices

# Run on specific device
flutter run -d <device_id>

# Debug build
flutter run --debug

# Release build
flutter run --release

# Build APK for Android
flutter build apk --release

# Build for iOS
flutter build ios --release

# Run tests
flutter test

# Clean project
flutter clean
```

## Performance Testing

### Debug Mode (Slower but better for debugging)
```bash
flutter run
```

### Release Mode (Fast - for actual testing)
```bash
flutter run --release
```

**Release mode is ~50x faster!**

## API Limits

- **NewsAPI Free Plan**: 100 requests/day
- **Rate Limit**: 12 requests/min
- **Articles per request**: Max 100 (we use 20)

Monitor your usage at: https://newsapi.org/account

## Support Resources

- [Flutter Docs](https://flutter.dev/docs)
- [GetX Documentation](https://github.com/jonataslaw/getx)
- [NewsAPI Docs](https://newsapi.org/docs)
- [Firebase Docs](https://firebase.google.com/docs)

## Version Info

- **App Version**: 1.0.0+1
- **Flutter**: ^3.8.1
- **GetX**: ^4.6.6
- **Firebase**: ^14.6.6

---

**Ready to run! 🚀**

Questions? Check SETUP_GUIDE.md or UPGRADE_SUMMARY.md
