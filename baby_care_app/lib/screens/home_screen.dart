import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/care_provider.dart';
import '../models/care_type.dart';
import '../widgets/care_record_card.dart';
import '../widgets/add_care_record_dialog.dart';

/// 메인 화면
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('아기 케어 기록'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          // 날짜 선택 버튼
          IconButton(
            icon: const Icon(Icons.calendar_today),
            onPressed: () => _selectDate(context),
          ),
        ],
      ),
      body: Consumer<CareProvider>(
        builder: (context, provider, child) {
          final todayRecords = provider.todayRecords;

          return Column(
            children: [
              // 날짜 표시
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  border: Border(
                    bottom: BorderSide(color: Colors.grey.shade300),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // 이전 날짜 버튼
                    IconButton(
                      icon: const Icon(Icons.chevron_left),
                      onPressed: () {
                        final previousDate = provider.currentDate
                            .subtract(const Duration(days: 1));
                        provider.changeDate(previousDate);
                      },
                    ),
                    // 현재 날짜 표시
                    Column(
                      children: [
                        Text(
                          DateFormat('yyyy년 MM월 dd일 (E)', 'ko_KR')
                              .format(provider.currentDate),
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (_isToday(provider.currentDate))
                          Text(
                            '오늘',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.blue.shade700,
                            ),
                          ),
                      ],
                    ),
                    // 다음 날짜 버튼
                    IconButton(
                      icon: const Icon(Icons.chevron_right),
                      onPressed: () {
                        final nextDate = provider.currentDate
                            .add(const Duration(days: 1));
                        if (!nextDate.isAfter(DateTime.now())) {
                          provider.changeDate(nextDate);
                        }
                      },
                    ),
                  ],
                ),
              ),

              // 빠른 추가 버튼들
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: CareType.values.map((type) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: ElevatedButton.icon(
                          icon: Text(
                            type.emoji,
                            style: const TextStyle(fontSize: 20),
                          ),
                          label: Text(type.koreanName),
                          onPressed: () => _showAddRecordDialog(context, type),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),

              // 기록 목록
              Expanded(
                child: todayRecords.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.baby_changing_station,
                              size: 100,
                              color: Colors.grey.shade300,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              '아직 기록이 없습니다',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey.shade500,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '위의 버튼을 눌러 기록을 추가하세요',
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey.shade400,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(8),
                        itemCount: todayRecords.length,
                        itemBuilder: (context, index) {
                          final record = todayRecords[index];
                          return CareRecordCard(record: record);
                        },
                      ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddRecordDialog(context, null),
        child: const Icon(Icons.add),
      ),
    );
  }

  /// 날짜 선택 다이얼로그
  Future<void> _selectDate(BuildContext context) async {
    final provider = Provider.of<CareProvider>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: provider.currentDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );

    if (picked != null && picked != provider.currentDate) {
      provider.changeDate(picked);
    }
  }

  /// 기록 추가 다이얼로그 표시
  void _showAddRecordDialog(BuildContext context, CareType? initialType) {
    showDialog(
      context: context,
      builder: (context) => AddCareRecordDialog(initialType: initialType),
    );
  }

  /// 오늘 날짜인지 확인
  bool _isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year &&
           date.month == now.month &&
           date.day == now.day;
  }
}
