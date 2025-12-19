import 'package:flutter/material.dart';
import 'package:nursery_app/data/models/health_record.dart';

class HealthRecordsScreen extends StatefulWidget {
  final String childId;
  
  const HealthRecordsScreen({super.key, required this.childId});
  
  @override
  _HealthRecordsScreenState createState() => _HealthRecordsScreenState();
}

class _HealthRecordsScreenState extends State<HealthRecordsScreen> {
  List<HealthRecord> records = [];
  
  @override
  void initState() {
    super.initState();
    _loadDemoRecords();
  }
  
  void _loadDemoRecords() {
    // Demo health records
    setState(() {
      records = [
        HealthRecord(
          id: '1',
          childId: widget.childId,
          date: DateTime.now().subtract(const Duration(days: 1)),
          temperature: 36.5,
          symptoms: 'None',
          notes: 'Healthy and active',
          recordedBy: 'Nurse Sarah',
        ),
        HealthRecord(
          id: '2',
          childId: widget.childId,
          date: DateTime.now().subtract(const Duration(days: 3)),
          temperature: 37.2,
          symptoms: 'Mild cough',
          medication: 'Cough syrup',
          notes: 'Resting well',
          recordedBy: 'Dr. Johnson',
        ),
        HealthRecord(
          id: '3',
          childId: widget.childId,
          date: DateTime.now().subtract(const Duration(days: 7)),
          temperature: 36.8,
          symptoms: 'None',
          notes: 'Regular checkup',
          recordedBy: 'Nurse Sarah',
        ),
      ];
    });
  }
  
  Widget _buildRecordCard(HealthRecord record) {
    Color statusColor = Colors.green;
    String status = 'Normal';
    
    if (record.temperature > 37.5) {
      statusColor = Colors.orange;
      status = 'Fever';
    }
    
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
                  '${record.date.day}/${record.date.month}/${record.date.year}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Chip(
                  label: Text(
                    status,
                    style: const TextStyle(color: Colors.white),
                  ),
                  backgroundColor: statusColor,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.thermostat, size: 20, color: Colors.red),
                const SizedBox(width: 8),
                Text('Temperature: ${record.temperature}°C'),
              ],
            ),
            if (record.symptoms.isNotEmpty) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.warning, size: 20, color: Colors.orange),
                  const SizedBox(width: 8),
                  Text('Symptoms: ${record.symptoms}'),
                ],
              ),
            ],
            if (record.medication != null && record.medication!.isNotEmpty) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.medical_services, size: 20, color: Colors.blue),
                  const SizedBox(width: 8),
                  Text('Medication: ${record.medication}'),
                ],
              ),
            ],
            if (record.notes.isNotEmpty) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.note, size: 20, color: Colors.grey),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text('Notes: ${record.notes}'),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 8),
            Text(
              'Recorded by: ${record.recordedBy}',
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
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Health Records'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              // TODO: Implement add health record
            },
          ),
        ],
      ),
      body: records.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.health_and_safety,
                    size: 60,
                    color: Colors.grey[300],
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'No health records yet',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 16),
              itemCount: records.length,
              itemBuilder: (context, index) {
                return _buildRecordCard(records[index]);
              },
            ),
    );
  }
}