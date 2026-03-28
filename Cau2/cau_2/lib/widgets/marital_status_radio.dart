import 'package:flutter/material.dart';

enum MaritalStatus { single, married, divorced }

class MaritalStatusRadio extends StatelessWidget {
  final MaritalStatus? groupValue;
  final ValueChanged<MaritalStatus?> onChanged;

  const MaritalStatusRadio({
    Key? key,
    required this.groupValue,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Tình trạng hôn nhân',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        RadioListTile<MaritalStatus>(
          title: const Text('Độc thân'),
          value: MaritalStatus.single,
          groupValue: groupValue,
          onChanged: onChanged,
          contentPadding: EdgeInsets.zero,
          dense: true,
        ),
        RadioListTile<MaritalStatus>(
          title: const Text('Kết hôn'),
          value: MaritalStatus.married,
          groupValue: groupValue,
          onChanged: onChanged,
          contentPadding: EdgeInsets.zero,
          dense: true,
        ),
        RadioListTile<MaritalStatus>(
          title: const Text('Ly hôn'),
          value: MaritalStatus.divorced,
          groupValue: groupValue,
          onChanged: onChanged,
          contentPadding: EdgeInsets.zero,
          dense: true,
        ),
      ],
    );
  }
}
