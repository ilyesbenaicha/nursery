class FoodEntry {
  final String id;
  final String childId;
  final DateTime date;
  final String mealType; // breakfast, lunch, snack, dinner
  final List<String> items;
  final int quantity; // in percentage (0-100)
  final String? notes;
  final String addedBy;
  
  FoodEntry({
    required this.id,
    required this.childId,
    required this.date,
    required this.mealType,
    required this.items,
    required this.quantity,
    this.notes,
    required this.addedBy,
  });
  
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'childId': childId,
      'date': date.toIso8601String(),
      'mealType': mealType,
      'items': items,
      'quantity': quantity,
      'notes': notes,
      'addedBy': addedBy,
    };
  }
  
  factory FoodEntry.fromMap(Map<String, dynamic> map) {
    return FoodEntry(
      id: map['id'],
      childId: map['childId'],
      date: DateTime.parse(map['date']),
      mealType: map['mealType'],
      items: List<String>.from(map['items']),
      quantity: map['quantity'],
      notes: map['notes'],
      addedBy: map['addedBy'],
    );
  }
}