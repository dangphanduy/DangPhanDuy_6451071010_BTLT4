import 'package:flutter/material.dart';

class IncomeSlider extends StatelessWidget {
  final double value;
  final ValueChanged<double> onChanged;

  const IncomeSlider({
    Key? key,
    required this.value,
    required this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Mức thu nhập',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        Align(
          alignment: Alignment.center,
          child: Text('Mức: ${value.toInt()} tr VND'),
        ),
        Slider(
          value: value,
          min: 0,
          max: 30,
          divisions: 30,
          label: value.round().toString(),
          onChanged: onChanged,
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('0\ntr VND', textAlign: TextAlign.center),
              Text('10\ntr VND', textAlign: TextAlign.center),
              Text('20\ntr VND', textAlign: TextAlign.center),
              Text('30\ntr VND', textAlign: TextAlign.center),
            ],
          ),
        ),
      ],
    );
  }
}
