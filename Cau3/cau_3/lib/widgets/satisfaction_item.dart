import 'package:flutter/material.dart';

class SatisfactionItem<T> extends StatelessWidget {
  final String title;
  final IconData icon;
  final T value;
  final T? groupValue;
  final ValueChanged<T?> onChanged;

  const SatisfactionItem({
    Key? key,
    required this.title,
    required this.icon,
    required this.value,
    required this.groupValue,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return RadioListTile<T>(
      secondary: Icon(icon, color: Colors.grey[700]),
      title: Text(title, style: const TextStyle(fontSize: 14)),
      value: value,
      groupValue: groupValue,
      onChanged: onChanged,
      controlAffinity: ListTileControlAffinity.trailing,
      dense: true,
    );
  }
}
