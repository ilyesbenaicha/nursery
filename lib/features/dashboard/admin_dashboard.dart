import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:nursery_app/core/constants/app_constants.dart';
import 'package:nursery_app/features/admin_panel/add_health_record.dart';
import 'package:nursery_app/features/admin_panel/manage_food_menu.dart';
import 'package:nursery_app/features/admin_panel/manage_children.dart';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  _AdminDashboardState createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  String userName = '';
  final int _currentIndex = 0;
  
  // Demo statistics
  final Map<String, dynamic> stats = {
    'totalChildren': 24,
    'presentToday': 20,
    'healthAlerts': 2,
    'pendingTasks': 5,
  };
  
  @override
  void initState() {
    super.initState();
    _loadUserData();
  }
  
  void _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      userName = prefs.getString(AppConstants.userNameKey) ?? 'Admin';
    });
  }
  
  void _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, '/login');
  }
  
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
      decoration: BoxDecoration(
        color: Colors.blue[800],
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Admin Panel',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                    ),
                  ),
                  Text(
                    userName,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              IconButton(
                icon: const Icon(Icons.logout, color: Colors.white),
                onPressed: _logout,
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Text(
            'Dashboard Overview',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildStatsGrid() {
    final statItems = [
      {
        'title': 'Total Children',
        'value': stats['totalChildren'].toString(),
        'icon': Icons.child_care,
        'color': Colors.blue,
      },
      {
        'title': 'Present Today',
        'value': stats['presentToday'].toString(),
        'icon': Icons.check_circle,
        'color': Colors.green,
      },
      {
        'title': 'Health Alerts',
        'value': stats['healthAlerts'].toString(),
        'icon': Icons.warning,
        'color': Colors.orange,
      },
      {
        'title': 'Pending Tasks',
        'value': stats['pendingTasks'].toString(),
        'icon': Icons.task,
        'color': Colors.purple,
      },
    ];
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 1.3,
        ),
        itemCount: statItems.length,
        itemBuilder: (context, index) {
          final item = statItems[index];
          return Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: (item['color'] as Color).withAlpha((0.1 * 255).round()),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      item['icon'] as IconData,
                      color: item['color'] as Color,
                      size: 24,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    item['value'] as String,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    item['title'] as String,
                    style: TextStyle(
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
  
  Widget _buildQuickActions() {
    final actions = [
      {
        'title': 'Add Health Record',
        'icon': Icons.health_and_safety,
        'color': Colors.red,
        'route': () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddHealthRecordScreen(),
            ),
          );
        },
      },
      {
        'title': 'Manage Food Menu',
        'icon': Icons.restaurant_menu,
        'color': Colors.amber,
        'route': () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ManageFoodMenuScreen(),
            ),
          );
        },
      },
      {
        'title': 'Manage Children',
        'icon': Icons.child_care,
        'color': Colors.green,
        'route': () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ManageChildrenScreen(),
            ),
          );
        },
      },
      {
        'title': 'View Reports',
        'icon': Icons.analytics,
        'color': Colors.purple,
        'route': () {},
      },
      {
        'title': 'Send Notifications',
        'icon': Icons.notifications,
        'color': Colors.blue,
        'route': () {},
      },
      {
        'title': 'Settings',
        'icon': Icons.settings,
        'color': Colors.grey,
        'route': () {},
      },
    ];
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Quick Actions',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.9,
            ),
            itemCount: actions.length,
            itemBuilder: (context, index) {
              final action = actions[index];
              return Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => (action['route'] as Function)(),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          action['icon'] as IconData,
                          color: action['color'] as Color,
                          size: 24,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          action['title'] as String,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
  
  Widget _buildRecentActivity() {
    final activities = [
      {'child': 'Emma', 'action': 'Health check completed', 'time': '10:30 AM'},
      {'child': 'Noah', 'action': 'Lunch served', 'time': '12:15 PM'},
      {'child': 'Sophia', 'action': 'Temperature: 37.2°C', 'time': '2:00 PM'},
      {'child': 'Liam', 'action': 'Parent notified', 'time': '3:30 PM'},
    ];
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.history, color: Colors.blue),
                  SizedBox(width: 8),
                  Text(
                    'Recent Activity',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Column(
                children: activities.map((activity) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 20,
                          child: Text(activity['child']![0]),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                activity['action']!,
                                style: const TextStyle(fontWeight: FontWeight.w500),
                              ),
                              Text(
                                activity['time']!,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _buildStatsGrid(),
                    _buildQuickActions(),
                    _buildRecentActivity(),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}