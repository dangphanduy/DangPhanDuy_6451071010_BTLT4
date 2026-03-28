import 'package:flutter/material.dart';

class Validator {
  static String? validateDate(DateTime? selectedDate) {
    if (selectedDate == null) {
      return 'Vui lòng chọn ngày';
    }
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final date = DateTime(
      selectedDate.year,
      selectedDate.month,
      selectedDate.day,
    );

    if (date.isBefore(today)) {
      return 'Ngày không hợp lệ (trong quá khứ)';
    }
    return null;
  }

  static String? validateTime(TimeOfDay? time) {
    if (time == null) {
      return 'Vui lòng chọn giờ';
    }
    return null;
  }

  static String? validateService(String? service) {
    if (service == null || service.isEmpty) {
      return 'Vui lòng chọn dịch vụ';
    }
    return null;
  }
}
