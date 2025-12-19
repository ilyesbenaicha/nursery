import 'package:flutter/material.dart';
import 'package:nursery_app/data/models/health_record.dart';

class AddHealthRecordScreen extends StatefulWidget {
  const AddHealthRecordScreen({super.key});

  @override
  _AddHealthRecordScreenState createState() => _AddHealthRecordScreenState();
}

class _AddHealthRecordScreenState extends State<AddHealthRecordScreen> {
  final _formKey = GlobalKey<FormState>();
  
  // Form controllers
  final TextEditingController _childNameController = TextEditingController();
  final TextEditingController _temperatureController = TextEditingController();
  final TextEditingController _symptomsController = TextEditingController();
  final TextEditingController _medicationController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();
  
  String _selectedChild = 'Emma Johnson';
  DateTime _selectedDate = DateTime.now();
  
  final List<String> _children = [
    'Emma Johnson',
    'Noah Johnson', 
    'Sophia Williams',
    'Liam Brown',
    'Olivia Davis'
  ];
  
  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _selectedDate) {
      if (!mounted) return;
      setState(() => _selectedDate = picked);
    }
  }
  
  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      // Create health record
      final record = HealthRecord(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        childId: _selectedChild,
        date: _selectedDate,
        temperature: double.parse(_temperatureController.text),
        symptoms: _symptomsController.text,
        medication: _medicationController.text.isNotEmpty ? _medicationController.text : null,
        notes: _notesController.text,
        recordedBy: 'Admin',
      );
      
      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Health record added successfully!'),
          backgroundColor: Colors.green,
        ),
      );
      
      // Clear form
      _formKey.currentState!.reset();
      setState(() {
        _selectedDate = DateTime.now();
        _selectedChild = 'Emma Johnson';
      });
      
      // Navigate back after delay (check mounted inside callback)
      Future.delayed(const Duration(seconds: 1), () {
        if (!mounted) return;
        Navigator.pop(context);
      });
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Health Record'),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _submitForm,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Child Selection
              const Text('Select Child', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                initialValue: _selectedChild,
                items: _children.map((child) {
                  return DropdownMenuItem(
                    value: child,
                    child: Text(child),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() => _selectedChild = value!);
                },
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.child_care),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please select a child';
                  }
                  return null;
                },
              ),
              
              const SizedBox(height: 20),
              
              // Date Picker
              const Text('Date', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              InkWell(
                onTap: _selectDate,
                child: InputDecorator(
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.calendar_today),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
                      ),
                      const Icon(Icons.arrow_drop_down),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 20),
              
              // Temperature Field
              TextFormField(
                controller: _temperatureController,
                decoration: const InputDecoration(
                  labelText: 'Temperature (°C)',
                  prefixIcon: Icon(Icons.thermostat),
                  hintText: 'e.g., 36.5',
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter temperature';
                  }
                  final temp = double.tryParse(value);
                  if (temp == null || temp < 35 || temp > 42) {
                    return 'Enter valid temperature (35-42°C)';
                  }
                  return null;
                },
              ),
              
              const SizedBox(height: 20),
              
              // Symptoms Field
              TextFormField(
                controller: _symptomsController,
                decoration: const InputDecoration(
                  labelText: 'Symptoms',
                  prefixIcon: Icon(Icons.warning),
                  hintText: 'e.g., Cough, Fever, etc.',
                ),
                maxLines: 2,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter symptoms';
                  }
                  return null;
                },
              ),
              
              const SizedBox(height: 20),
              
              // Medication Field
              TextFormField(
                controller: _medicationController,
                decoration: const InputDecoration(
                  labelText: 'Medication (Optional)',
                  prefixIcon: Icon(Icons.medical_services),
                  hintText: 'e.g., Paracetamol 5ml',
                ),
              ),
              
              const SizedBox(height: 20),
              
              // Notes Field
              TextFormField(
                controller: _notesController,
                decoration: const InputDecoration(
                  labelText: 'Additional Notes',
                  prefixIcon: Icon(Icons.note),
                ),
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please add some notes';
                  }
                  return null;
                },
              ),
              
              const SizedBox(height: 30),
              
              // Vital Signs Section
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Vital Signs (Optional)',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              decoration: const InputDecoration(
                                labelText: 'Heart Rate',
                                suffixText: 'bpm',
                              ),
                              keyboardType: TextInputType.number,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: TextFormField(
                              decoration: const InputDecoration(
                                labelText: 'Respiration',
                                suffixText: '/min',
                              ),
                              keyboardType: TextInputType.number,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 30),
              
              // Submit Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitForm,
                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Text('Save Health Record'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}