import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../models/care_record.dart';
import '../providers/care_provider.dart';
import 'add_care_record_dialog.dart';

/// 케어 기록 카드 위젯
class CareRecordCard extends StatelessWidget {
  final CareRecord record;

  const CareRecordCard({
    super.key,
    required this.record,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: _getColorForType(record.type.name),
          child: Text(
            record.type.emoji,
            style: const TextStyle(fontSize: 24),
          ),
        ),
        title: Row(
          children: [
            Text(
              record.type.koreanName,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              DateFormat('HH:mm').format(record.timestamp),
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
        subtitle: record.note.isNotEmpty
            ? Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  record.note,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              )
            : null,
        trailing: PopupMenuButton<String>(
          icon: const Icon(Icons.more_vert),
          onSelected: (value) {
            if (value == 'edit') {
              _showEditDialog(context);
            } else if (value == 'delete') {
              _showDeleteConfirmation(context);
            }
          },
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: 'edit',
              child: Row(
                children: [
                  Icon(Icons.edit, size: 20),
                  SizedBox(width: 8),
                  Text('수정'),
                ],
              ),
            ),
            const PopupMenuItem(
              value: 'delete',
              child: Row(
                children: [
                  Icon(Icons.delete, size: 20, color: Colors.red),
                  SizedBox(width: 8),
                  Text('삭제', style: TextStyle(color: Colors.red)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 타입별 색상 반환
  Color _getColorForType(String typeName) {
    switch (typeName) {
      case 'feeding':
        return Colors.blue.shade100;
      case 'diaper':
        return Colors.orange.shade100;
      case 'babyFood':
        return Colors.green.shade100;
      case 'sleep':
        return Colors.purple.shade100;
      case 'medicine':
        return Colors.red.shade100;
      case 'temperature':
        return Colors.pink.shade100;
      case 'memo':
        return Colors.grey.shade100;
      default:
        return Colors.grey.shade100;
    }
  }

  /// 수정 다이얼로그 표시
  void _showEditDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AddCareRecordDialog(
        initialType: record.type,
        existingRecord: record,
      ),
    );
  }

  /// 삭제 확인 다이얼로그
  void _showDeleteConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('삭제 확인'),
        content: const Text('이 기록을 삭제하시겠습니까?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('취소'),
          ),
          TextButton(
            onPressed: () {
              Provider.of<CareProvider>(context, listen: false)
                  .deleteRecord(record.id);
              Navigator.of(context).pop();
            },
            style: TextButton.styleFrom(
              foregroundColor: Colors.red,
            ),
            child: const Text('삭제'),
          ),
        ],
      ),
    );
  }
}
