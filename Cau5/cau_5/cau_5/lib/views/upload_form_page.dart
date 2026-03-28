import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../utils/validator.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/custom_file_picker.dart';
import '../widgets/custom_checkbox.dart';

class UploadFormPage extends StatefulWidget {
  const UploadFormPage({super.key});

  @override
  State<UploadFormPage> createState() => _UploadFormPageState();
}

class _UploadFormPageState extends State<UploadFormPage> {
  final _formKey = GlobalKey<FormState>();
  
  String? _name;
  String? _email;
  PlatformFile? _cvFile;
  bool _isConfirmed = false;
  String? _fileError;

  void _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx'],
    );

    if (result != null) {
      setState(() {
        _cvFile = result.files.first;
        _fileError = null; // Clear error if file picked
      });
    }
  }

  void _submitForm() {
    bool hasError = false;

    if (_cvFile == null) {
      setState(() {
        _fileError = 'Vui lòng upload CV của bạn!';
      });
      hasError = true;
    } else {
      setState(() {
        _fileError = null;
      });
    }

    if (!_isConfirmed) {
      // Show snackbar or something if not confirmed? Requirement didn't say, but good UX.
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng xác nhận thông tin là chính xác')),
      );
      hasError = true;
    }

    if (_formKey.currentState!.validate() && !hasError) {
      _formKey.currentState!.save();
      // Proceed with upload
      debugPrint('Name: $_name, Email: $_email, CV: ${_cvFile?.name}');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nộp hồ sơ thành công!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bài 5: Form upload hồ sơ', style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF1B4D45), // Dark green color from image
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextField(
                label: 'Họ và tên',
                hintText: 'Full Name',
                validator: Validator.validateName,
                onSaved: (value) => _name = value,
              ),
              CustomTextField(
                label: 'Email',
                hintText: 'Hint Email',
                keyboardType: TextInputType.emailAddress,
                validator: Validator.validateEmail,
                onSaved: (value) => _email = value,
              ),
              CustomFilePicker(
                selectedFile: _cvFile,
                onSelectFile: _pickFile,
                errorText: _fileError,
              ),
              CustomCheckbox(
                value: _isConfirmed,
                onChanged: (value) {
                  setState(() {
                    _isConfirmed = value ?? false;
                  });
                },
                label: 'Tôi xác nhận thông tin là chính xác.',
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF0A05A), // Orange color from image
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Nộp Hồ Sơ',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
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
