import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../models/care_type.dart';
import '../models/care_record.dart';
import '../providers/care_provider.dart';

/// 기록 추가/수정 다이얼로그
class AddCareRecordDialog extends StatefulWidget {
  final CareType? initialType;
  final CareRecord? existingRecord;

  const AddCareRecordDialog({
    super.key,
    this.initialType,
    this.existingRecord,
  });

  @override
  State<AddCareRecordDialog> createState() => _AddCareRecordDialogState();
}

class _AddCareRecordDialogState extends State<AddCareRecordDialog> {
  late CareType _selectedType;
  late DateTime _selectedDateTime;
  final _noteController = TextEditingController();

  @override
  void initState() {
    super.initState();

    if (widget.existingRecord != null) {
      // 수정 모드
      _selectedType = widget.existingRecord!.type;
      _selectedDateTime = widget.existingRecord!.timestamp;
      _noteController.text = widget.existingRecord!.note;
    } else {
      // 추가 모드
      _selectedType = widget.initialType ?? CareType.feeding;
      _selectedDateTime = DateTime.now();
    }
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditMode = widget.existingRecord != null;

    return AlertDialog(
      title: Text(isEditMode ? '기록 수정' : '기록 추가'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 타입 선택
            const Text(
              '종류',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: CareType.values.map((type) {
                final isSelected = _selectedType == type;
                return FilterChip(
                  label: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(type.emoji),
                      const SizedBox(width: 4),
                      Text(type.koreanName),
                    ],
                  ),
                  selected: isSelected,
                  onSelected: (selected) {
                    if (selected) {
                      setState(() {
                        _selectedType = type;
                      });
                    }
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 16),

            // 날짜 선택
            const Text(
              '날짜',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 8),
            InkWell(
              onTap: _selectDate,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.calendar_today, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      DateFormat('yyyy-MM-dd').format(_selectedDateTime),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // 시간 선택
            const Text(
              '시간',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 8),
            InkWell(
              onTap: _selectTime,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.access_time, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      DateFormat('HH:mm').format(_selectedDateTime),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // 메모
            const Text(
              '메모',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _noteController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: '추가 메모를 입력하세요 (선택사항)',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('취소'),
        ),
        ElevatedButton(
          onPressed: _saveRecord,
          child: Text(isEditMode ? '수정' : '추가'),
        ),
      ],
    );
  }

  /// 날짜 선택
  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDateTime,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        _selectedDateTime = DateTime(
          picked.year,
          picked.month,
          picked.day,
          _selectedDateTime.hour,
          _selectedDateTime.minute,
        );
      });
    }
  }

  /// 시간 선택
  Future<void> _selectTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_selectedDateTime),
    );

    if (picked != null) {
      setState(() {
        _selectedDateTime = DateTime(
          _selectedDateTime.year,
          _selectedDateTime.month,
          _selectedDateTime.day,
          picked.hour,
          picked.minute,
        );
      });
    }
  }

  /// 기록 저장
  void _saveRecord() {
    final provider = Provider.of<CareProvider>(context, listen: false);

    if (widget.existingRecord != null) {
      // 수정 모드
      final updatedRecord = widget.existingRecord!.copyWith(
        type: _selectedType,
        timestamp: _selectedDateTime,
        note: _noteController.text,
      );
      provider.updateRecord(updatedRecord);
    } else {
      // 추가 모드
      provider.addRecord(
        _selectedType,
        _selectedDateTime,
        _noteController.text,
      );
    }

    Navigator.of(context).pop();
  }
}
