class HealthRecord {
  final String id;
  final String childId;
  final DateTime date;
  final double temperature;
  final String symptoms;
  final String? medication;
  final String notes;
  final String recordedBy;
  
  HealthRecord({
    required this.id,
    required this.childId,
    required this.date,
    required this.temperature,
    required this.symptoms,
    this.medication,
    required this.notes,
    required this.recordedBy,
  });
  
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'childId': childId,
      'date': date.toIso8601String(),
      'temperature': temperature,
      'symptoms': symptoms,
      'medication': medication,
      'notes': notes,
      'recordedBy': recordedBy,
    };
  }
  
  factory HealthRecord.fromMap(Map<String, dynamic> map) {
    return HealthRecord(
      id: map['id'],
      childId: map['childId'],
      date: DateTime.parse(map['date']),
      temperature: map['temperature'].toDouble(),
      symptoms: map['symptoms'],
      medication: map['medication'],
      notes: map['notes'],
      recordedBy: map['recordedBy'],
    );
  }
}