import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'app_initialization.dart'; // Import the class
import '../views/layout/viewmodels/main_viewmodel.dart';

// FUTURE VIEWMODELS
// import '../views/auth/auth_viewmodel.dart';

class AppProviders {
  static List<SingleChildWidget> getProviders(AppInitialization config) {
    return [
      // 1. Main ViewModel (Theme)
      ChangeNotifierProvider(
        create: (_) => MainViewModel(initialDark: config.isDarkMode),
      ),

      // 2. Example Future Auth (Using token)
      // ChangeNotifierProvider(
      //   create: (_) => AuthViewModel(token: config.authToken), Please refer to app_initialization.dart
      // ),
    ];
  }
}