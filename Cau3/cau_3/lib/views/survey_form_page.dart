import 'package:flutter/material.dart';
import '../widgets/interest_item.dart';
import '../widgets/satisfaction_item.dart';
import '../utils/validator.dart';

class SurveyFormPage extends StatefulWidget {
  @override
  _SurveyFormPageState createState() => _SurveyFormPageState();
}

class _SurveyFormPageState extends State<SurveyFormPage> {
  final List<Map<String, dynamic>> _interests = [
    {'title': 'Phim ảnh (Movies)', 'icon': Icons.movie, 'value': false},
    {'title': 'Thể thao (Sports)', 'icon': Icons.sports_soccer, 'value': false},
    {'title': 'Âm nhạc (Music)', 'icon': Icons.music_note, 'value': false},
    {'title': 'Du lịch (Travel)', 'icon': Icons.beach_access, 'value': false},
  ];

  final List<Map<String, dynamic>> _satisfactions = [
    {'title': 'Hài lòng (Satisfied)', 'icon': Icons.sentiment_satisfied_alt, 'value': 'Satisfied'},
    {'title': 'Bình thường (Neutral)', 'icon': Icons.sentiment_neutral, 'value': 'Neutral'},
    {'title': 'Chưa hài lòng (Unsatisfied)', 'icon': Icons.sentiment_dissatisfied, 'value': 'Unsatisfied'},
  ];

  String? _selectedSatisfaction = 'Satisfied';
  final TextEditingController _notesController = TextEditingController();
  bool _showValidationError = false;

  void _validateAndSubmit() {
    setState(() {
      _showValidationError = !Validator.isInterestSelected(_interests);
    });

    if (!_showValidationError) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Khảo sát đã được gửi!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Survey', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader('SỞ THÍCH (INTERESTS)'),
            ..._interests.map((interest) {
              return InterestItem(
                title: interest['title'],
                icon: interest['icon'],
                value: interest['value'],
                onChanged: (val) {
                  setState(() {
                    interest['value'] = val;
                  });
                },
              );
            }).toList(),
            _buildSectionHeader('MỨC ĐỘ HÀI LÒNG (SATISFACTION LEVEL)'),
            ..._satisfactions.map((sat) {
              return SatisfactionItem<String>(
                title: sat['title'],
                icon: sat['icon'],
                value: sat['value'],
                groupValue: _selectedSatisfaction,
                onChanged: (val) {
                  setState(() {
                    _selectedSatisfaction = val;
                  });
                },
              );
            }).toList(),
            if (_showValidationError)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: Container(
                  padding: const EdgeInsets.all(8.0),
                  decoration: BoxDecoration(
                    color: Colors.red[50],
                    border: Border.all(color: Colors.red),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.error_outline, color: Colors.red),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('Validate', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                          Text('Bạn phải chọn ít nhất 1 sở thích', style: TextStyle(color: Colors.red)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            _buildSectionHeader('GHI CHÚ THÊM (ADDITIONAL NOTES)'),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                controller: _notesController,
                maxLines: 3,
                decoration: const InputDecoration(
                  hintText: 'Ghi chú thêm...',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _validateAndSubmit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text('Gửi Khảo Sát', style: TextStyle(color: Colors.white, fontSize: 16)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: Colors.grey[100],
      child: Text(
        title,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.grey[700],
        ),
      ),
    );
  }
}
