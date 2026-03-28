import 'package:flutter/material.dart';
import '../widgets/text_input_field.dart';
import '../widgets/gender_dropdown.dart';
import '../widgets/marital_status_radio.dart';
import '../widgets/income_slider.dart';

class PersonalInformationPage extends StatefulWidget {
  const PersonalInformationPage({Key? key}) : super(key: key);

  @override
  State<PersonalInformationPage> createState() => _PersonalInformationPageState();
}

class _PersonalInformationPageState extends State<PersonalInformationPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  
  String? _selectedGender = 'Nam';
  final List<String> _genders = ['Nam', 'Nữ', 'Khác'];
  
  MaritalStatus? _maritalStatus = MaritalStatus.married;
  double _incomeLevel = 15.0;

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Thông tin đã được lưu')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FORM THÔNG TIN CÁ NHÂN'),
        backgroundColor: const Color(0xFF1B4332),
        foregroundColor: Colors.white,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            // Quay lại trang trước đó
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextInputField(
                label: 'Họ và tên',
                hint: 'Nhập tên của bạn',
                controller: _nameController,
              ),
              TextInputField(
                label: 'Tuổi',
                hint: 'Nhập tuổi của bạn',
                controller: _ageController,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Vui lòng nhập tuổi';
                  }
                  final age = int.tryParse(value);
                  if (age == null || age <= 0) {
                    return 'Tuổi phải > 0';
                  }
                  return null;
                },
              ),
              GenderDropdown(
                value: _selectedGender,
                items: _genders,
                onChanged: (value) {
                  setState(() {
                    _selectedGender = value;
                  });
                },
              ),
              MaritalStatusRadio(
                groupValue: _maritalStatus,
                onChanged: (value) {
                  setState(() {
                    _maritalStatus = value;
                  });
                },
              ),
              IncomeSlider(
                value: _incomeLevel,
                onChanged: (value) {
                  setState(() {
                    _incomeLevel = value;
                  });
                },
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _submitForm,
        backgroundColor: const Color(0xFF1B4332),
        child: const Icon(Icons.save, color: Colors.white),
      ),
    );
  }
}
