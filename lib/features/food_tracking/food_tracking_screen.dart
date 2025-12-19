import 'package:flutter/material.dart';
import 'package:nursery_app/data/models/food_entry.dart';

class FoodTrackingScreen extends StatefulWidget {
  final String childId;
  
  const FoodTrackingScreen({super.key, required this.childId});
  
  @override
  _FoodTrackingScreenState createState() => _FoodTrackingScreenState();
}

class _FoodTrackingScreenState extends State<FoodTrackingScreen> {
  List<FoodEntry> foodEntries = [];
  DateTime selectedDate = DateTime.now();
  
  @override
  void initState() {
    super.initState();
    _loadDemoData();
  }
  
  void _loadDemoData() {
    // Demo food entries
    setState(() {
      foodEntries = [
        FoodEntry(
          id: '1',
          childId: widget.childId,
          date: DateTime.now(),
          mealType: 'Breakfast',
          items: ['Oatmeal', 'Banana', 'Milk'],
          quantity: 90,
          notes: 'Finished all',
          addedBy: 'Teacher Maria',
        ),
        FoodEntry(
          id: '2',
          childId: widget.childId,
          date: DateTime.now(),
          mealType: 'Lunch',
          items: ['Chicken Soup', 'Rice', 'Vegetables'],
          quantity: 80,
          notes: 'Left some vegetables',
          addedBy: 'Teacher Maria',
        ),
        FoodEntry(
          id: '3',
          childId: widget.childId,
          date: DateTime.now(),
          mealType: 'Snack',
          items: ['Apple', 'Crackers'],
          quantity: 100,
          addedBy: 'Teacher Maria',
        ),
      ];
    });
  }
  
  Widget _buildMealCard(FoodEntry entry) {
    Color progressColor = Colors.green;
    if (entry.quantity < 50) progressColor = Colors.red;
    if (entry.quantity < 80) progressColor = Colors.orange;
    
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  entry.mealType,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Chip(
                  label: Text(
                    '${entry.quantity}%',
                    style: const TextStyle(color: Colors.white),
                  ),
                  backgroundColor: progressColor,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: entry.items.map((item) {
                return Chip(
                  label: Text(item),
                  backgroundColor: Colors.blue[50],
                );
              }).toList(),
            ),
            if (entry.notes != null && entry.notes!.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(
                'Notes: ${entry.notes}',
                style: TextStyle(
                  color: Colors.grey[600],
                ),
              ),
            ],
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: entry.quantity / 100,
              backgroundColor: Colors.grey[200],
              color: progressColor,
              minHeight: 6,
              borderRadius: BorderRadius.circular(3),
            ),
            const SizedBox(height: 8),
            Text(
              'Added by: ${entry.addedBy}',
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildNutritionSummary() {
    const totalCalories = 850;
    const protein = 32;
    const carbs = 120;
    const fat = 18;
    
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Nutrition Summary',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNutritionItem('Calories', '$totalCalories kcal', Icons.local_fire_department, Colors.red),
                _buildNutritionItem('Protein', '${protein}g', Icons.fitness_center, Colors.blue),
                _buildNutritionItem('Carbs', '${carbs}g', Icons.grain, Colors.green),
                _buildNutritionItem('Fat', '${fat}g', Icons.water_drop, Colors.amber),
              ],
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildNutritionItem(String label, String value, IconData icon, Color color) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withAlpha((0.1 * 255).round()),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(height: 8),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }
  
  @override
  Widget build(BuildContext context) {
    final todaysEntries = foodEntries.where((entry) => 
      entry.date.day == selectedDate.day &&
      entry.date.month == selectedDate.month &&
      entry.date.year == selectedDate.year
    ).toList();
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Food Tracking'),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_today),
            onPressed: () {
              // TODO: Implement date picker
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Date selector
          Container(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: const Icon(Icons.chevron_left),
                  onPressed: () {
                    setState(() {
                      selectedDate = selectedDate.subtract(const Duration(days: 1));
                    });
                  },
                ),
                Expanded(
                  child: Center(
                    child: Text(
                      '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.chevron_right),
                  onPressed: () {
                    setState(() {
                      selectedDate = selectedDate.add(const Duration(days: 1));
                    });
                  },
                ),
              ],
            ),
          ),
          
          Expanded(
            child: todaysEntries.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.restaurant,
                          size: 60,
                          color: Colors.grey[300],
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          'No food entries for today',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  )
                : ListView(
                    children: [
                      _buildNutritionSummary(),
                      ...todaysEntries.map((entry) => _buildMealCard(entry)).toList(),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}