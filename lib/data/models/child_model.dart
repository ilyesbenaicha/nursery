class Child {
  final String id;
  final String name;
  final String parentId;
  final DateTime birthDate;
  final String? photoUrl;
  final List<String> allergies;
  final Map<String, dynamic>? growthData;
  
  Child({
    required this.id,
    required this.name,
    required this.parentId,
    required this.birthDate,
    this.photoUrl,
    this.allergies = const [],
    this.growthData,
  });
  
  // Convert to Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'parentId': parentId,
      'birthDate': birthDate.toIso8601String(),
      'photoUrl': photoUrl,
      'allergies': allergies,
      'growthData': growthData,
    };
  }
  
  // Create from Map
  factory Child.fromMap(Map<String, dynamic> map) {
    return Child(
      id: map['id'],
      name: map['name'],
      parentId: map['parentId'],
      birthDate: DateTime.parse(map['birthDate']),
      photoUrl: map['photoUrl'],
      allergies: List<String>.from(map['allergies'] ?? []),
      growthData: map['growthData'],
    );
  }
}