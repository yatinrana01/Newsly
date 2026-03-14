import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'controllers/theme_controller.dart';
import 'themes/app_theme_config.dart';
import 'views/home_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load environment variables
  await dotenv.load();

  // Initialize ThemeController before running app
  Get.put(ThemeController());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ThemeController>(
      builder: (themeController) {
        return GetMaterialApp(
          title: 'QuickNews',
          debugShowCheckedModeBanner: false,
          themeMode: _getThemeMode(themeController.themeMode.value),
          theme: AppThemeConfig.getLightTheme(),
          darkTheme: AppThemeConfig.getDarkTheme(),
          defaultTransition: Transition.fadeIn,
          transitionDuration: const Duration(milliseconds: 350),
          home: const HomeView(),
          // Error handling for production
          onUnknownRoute: (settings) {
            return MaterialPageRoute(
              builder: (_) => const ErrorScreen(),
            );
          },
        );
      },
    );
  }

  ThemeMode _getThemeMode(dynamic mode) {
    if (mode == null) return ThemeMode.dark;
    
    // Handle AppThemeMode from theme_controller
    final modeStr = mode.toString();
    if (modeStr.contains('light')) {
      return ThemeMode.light;
    } else if (modeStr.contains('system')) {
      return ThemeMode.system;
    } else {
      return ThemeMode.dark;
    }
  }
}

/// Error Screen for unhandled routes
class ErrorScreen extends StatelessWidget {
  const ErrorScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Error'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            const Text(
              'Page not found',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Get.offAll(() => const HomeView()),
              child: const Text('Go to Home'),
            ),
          ],
        ),
      ),
    );
  }
}
