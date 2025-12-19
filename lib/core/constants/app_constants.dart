class AppConstants {
  static const String appName = 'Nursery Care';
  static const String appVersion = '1.0.0';
  
  // Local storage keys
  static const String isLoggedInKey = 'is_logged_in';
  static const String userTypeKey = 'user_type';
  static const String userIdKey = 'user_id';
  static const String userNameKey = 'user_name';
  
  // Demo data
  static const List<String> mealTypes = ['Breakfast', 'Lunch', 'Snack', 'Dinner'];
  static const List<String> healthMetrics = ['Temperature', 'Sleep', 'Appetite', 'Activity'];
}

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String parentHome = '/parent/home';
  static const String adminHome = '/admin/home';
  static const String childProfile = '/child/profile';
  static const String healthRecords = '/health/records';
  static const String foodTracking = '/food/tracking';
  static const String addRecord = '/add/record';
  static const String settings = '/settings';
}
