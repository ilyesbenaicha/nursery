import 'package:flutter/material.dart';
import 'package:nursery_app/data/models/child_model.dart';
import 'package:nursery_app/features/health_records/health_records_screen.dart';
import 'package:nursery_app/features/food_tracking/food_tracking_screen.dart';

class ChildProfileScreen extends StatelessWidget {
  final Child child;
  
  const ChildProfileScreen({super.key, required this.child});
  
  Widget _buildInfoCard(String title, String value, IconData icon) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, color: Colors.blue),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    final age = _calculateAge(child.birthDate);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Child Profile'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Profile Header
            Container(
              padding: const EdgeInsets.all(20),
              color: Theme.of(context).primaryColor.withAlpha((0.1 * 255).round()),
              child: Row(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.child_care,
                      size: 40,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          child.name,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text('Age: $age'),
                        if (child.allergies.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(
                              'Allergies: ${child.allergies.join(", ")}',
                              style: TextStyle(
                                color: Colors.orange[700],
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            // Quick Actions
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => HealthRecordsScreen(childId: child.id),
                          ),
                        );
                      },
                      icon: const Icon(Icons.health_and_safety),
                      label: const Text('Health Records'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => FoodTrackingScreen(childId: child.id),
                          ),
                        );
                      },
                      icon: const Icon(Icons.restaurant),
                      label: const Text('Food Tracking'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            // Info Cards
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  _buildInfoCard('Date of Birth', 
                    '${child.birthDate.day}/${child.birthDate.month}/${child.birthDate.year}', 
                    Icons.cake),
                  
                  if (child.growthData != null) ...[
                    const SizedBox(height: 16),
                    _buildInfoCard('Height', 
                      '${child.growthData!['height']} cm', 
                      Icons.height),
                    
                    const SizedBox(height: 16),
                    _buildInfoCard('Weight', 
                      '${child.growthData!['weight']} kg', 
                      Icons.monitor_weight),
                    
                    if (child.growthData!['lastCheckup'] != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 16),
                        child: _buildInfoCard('Last Checkup', 
                          child.growthData!['lastCheckup'], 
                          Icons.medical_services),
                      ),
                  ],
                ],
              ),
            ),
            
            // Daily Routine
            Padding(
              padding: const EdgeInsets.all(16),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Daily Routine',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 16),
                      _buildRoutineItem('8:00 AM', 'Arrival & Breakfast'),
                      _buildRoutineItem('9:00 AM', 'Learning Activities'),
                      _buildRoutineItem('12:00 PM', 'Lunch Time'),
                      _buildRoutineItem('1:00 PM', 'Nap Time'),
                      _buildRoutineItem('3:00 PM', 'Snack & Play'),
                      _buildRoutineItem('5:00 PM', 'Pickup Time'),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildRoutineItem(String time, String activity) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          SizedBox(
            width: 80,
            child: Text(
              time,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: Colors.blue[700],
              ),
            ),
          ),
          Expanded(
            child: Text(activity),
          ),
        ],
      ),
    );
  }
  
  String _calculateAge(DateTime birthDate) {
    final now = DateTime.now();
    int years = now.year - birthDate.year;
    int months = now.month - birthDate.month;
    
    if (months < 0) {
      years--;
      months += 12;
    }
    
    return years > 0 ? '$years years' : '$months months';
  }
}