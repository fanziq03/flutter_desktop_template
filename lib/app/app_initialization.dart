import 'package:shared_preferences/shared_preferences.dart';

/// Loads any configuration needed before the app starts.
/// Returns configuration values that other parts of the app need.
class AppInitialization {
  final bool isDarkMode;

  const AppInitialization({required this.isDarkMode});

  static Future<AppInitialization> initialize() async {
    final prefs = await SharedPreferences.getInstance();
    final isDarkMode = prefs.getBool('isDarkMode') ?? false;

    return AppInitialization(isDarkMode: isDarkMode);
  }
}
