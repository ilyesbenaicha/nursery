import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:nursery_app/core/themes/app_theme.dart';
import 'package:nursery_app/features/auth/screens/login_screen.dart';
import 'package:nursery_app/features/dashboard/parent_dashboard.dart';
import 'package:nursery_app/features/dashboard/admin_dashboard.dart';

class SplashScreen extends StatefulWidget {
  final SharedPreferences prefs;
  
  const SplashScreen({super.key, required this.prefs});
  
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  
  @override
  void initState() {
    super.initState();
    
    // Initialize animation
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    );
    
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    
    _controller.forward();
    
    // Navigate after delay
    Timer(const Duration(seconds: 3), () {
      _navigateToNextScreen();
    });
  }
  
  void _navigateToNextScreen() {
    final isLoggedIn = widget.prefs.getBool('is_logged_in') ?? false;
    final userType = widget.prefs.getString('user_type') ?? '';
    
    if (isLoggedIn) {
      if (userType == 'parent') {
        Navigator.pushReplacementNamed(context, '/parent/home');
      } else if (userType == 'admin') {
        Navigator.pushReplacementNamed(context, '/admin/home');
      } else {
        Navigator.pushReplacementNamed(context, '/login');
      }
    } else {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }
  
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.primaryColor,
      body: Center(
        child: ScaleTransition(
          scale: _animation,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // App Logo/Icon
              Container(
                width: 120,
                height: 120,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 20,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Icon(
                  Icons.child_care,
                  size: 60,
                  color: AppTheme.lightTheme.primaryColor,
                ),
              ),
              
              const SizedBox(height: 30),
              
              // App Name
              const Text(
                'Nursery Care',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontFamily: 'Poppins',
                ),
              ),
              
              const SizedBox(height: 10),
              
              // Tagline
              const Text(
                'Keeping Little Ones Healthy & Happy',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white70,
                ),
              ),
              
              const SizedBox(height: 40),
              
              // Loading indicator
              const CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}