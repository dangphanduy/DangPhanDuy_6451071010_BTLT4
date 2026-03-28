import 'package:flutter/material.dart';

class ServiceDropdown extends StatelessWidget {
  final String? selectedService;
  final ValueChanged<String?> onChanged;
  final FormFieldValidator<String>? validator;

  const ServiceDropdown({
    super.key,
    required this.selectedService,
    required this.onChanged,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: selectedService,
      validator: validator,
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade400, width: 1),
        ),
        filled: true,
        fillColor: Colors.grey.shade200,
      ),
      items: const [
        DropdownMenuItem(
          value: 'Kiểm tra tổng quát',
          child: Text('Kiểm tra tổng quát'),
        ),
        DropdownMenuItem(value: 'Dịch vụ 2', child: Text('Dịch vụ 2')),
        DropdownMenuItem(value: 'Dịch vụ 3', child: Text('Dịch vụ 3')),
      ],
      onChanged: onChanged,
    );
  }
}
