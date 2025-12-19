import 'package:flutter/material.dart';
import 'package:nursery_app/core/themes/app_theme.dart';
import 'package:nursery_app/features/auth/screens/login_screen.dart';
import 'package:nursery_app/features/splash/splash_screen.dart';
import 'package:nursery_app/features/dashboard/parent_dashboard.dart';
import 'package:nursery_app/features/dashboard/admin_dashboard.dart';
import 'package:nursery_app/features/child_profile/child_profile_screen.dart';
import 'package:nursery_app/data/models/child_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize shared preferences
  final prefs = await SharedPreferences.getInstance();
  
  runApp(MyApp(prefs: prefs));
}

class MyApp extends StatelessWidget {
  final SharedPreferences prefs;
  
  const MyApp({super.key, required this.prefs});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nursery Care',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      
      initialRoute: '/',
      routes: {
        '/': (context) => SplashScreen(prefs: prefs),
        '/login': (context) => LoginScreen(),
        '/parent/home': (context) => ParentDashboard(),
        '/admin/home': (context) => AdminDashboard(),
        '/child/profile': (context) {
          final args = ModalRoute.of(context)?.settings.arguments;
          if (args is Child) {
            return ChildProfileScreen(child: args);
          }
          // Safe fallback placeholder child when no argument provided
          return ChildProfileScreen(
            child: Child(
              id: 'unknown',
              name: 'Unknown',
              parentId: '',
              birthDate: DateTime.now(),
            ),
          );
        },
      },
      
      // Add onGenerateRoute for dynamic routes
      onGenerateRoute: (settings) {
        // Handle dynamic routes here if needed
        return null;
      },
    );
  }
}