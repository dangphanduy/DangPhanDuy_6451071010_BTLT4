import 'package:flutter/material.dart';
import '../widgets/date_picker_field.dart';
import '../widgets/time_picker_field.dart';
import '../widgets/service_dropdown.dart';
import '../utils/validator.dart';

class SchedulePage extends StatefulWidget {
  const SchedulePage({super.key});

  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage> {
  final _formKey = GlobalKey<FormState>();

  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  String? _selectedService = 'Kiểm tra tổng quát';

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      // Validation passed
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Đặt lịch thành công!')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'ĐẶT LỊCH HẸN',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(
          0xFF1A4D2E,
        ), // Dark green color matching image
        centerTitle: true,
      ),
      backgroundColor: Colors.grey.shade100,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Chọn ngày',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 8),
              DatePickerField(
                selectedDate: _selectedDate,
                onChanged: (date) {
                  setState(() {
                    _selectedDate = date;
                  });
                  // Validate immediately on change if you want, but standard is on submit
                },
                validator: (value) => Validator.validateDate(_selectedDate),
              ),
              const SizedBox(height: 20),

              const Text(
                'Chọn giờ',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 8),
              TimePickerField(
                selectedTime: _selectedTime,
                onChanged: (time) {
                  setState(() {
                    _selectedTime = time;
                  });
                },
                validator: (value) => Validator.validateTime(_selectedTime),
              ),
              const SizedBox(height: 20),

              const Text(
                'Chọn dịch vụ',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 8),
              ServiceDropdown(
                selectedService: _selectedService,
                onChanged: (service) {
                  setState(() {
                    _selectedService = service;
                  });
                },
                validator: (value) =>
                    Validator.validateService(_selectedService),
              ),
              const SizedBox(height: 40),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange.shade800,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Xác nhận Đặt lịch',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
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
