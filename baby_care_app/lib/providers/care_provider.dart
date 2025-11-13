import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import '../models/care_record.dart';
import '../models/care_type.dart';
import '../services/storage_service.dart';

/// 케어 기록 관리 Provider
class CareProvider with ChangeNotifier {
  final StorageService _storageService = StorageService();

  List<CareRecord> _records = [];
  DateTime _currentDate = DateTime.now();
  Timer? _midnightTimer;

  CareProvider() {
    _initializeMidnightTimer();
    loadRecords();
  }

  List<CareRecord> get records => _records;
  DateTime get currentDate => _currentDate;

  /// 현재 날짜의 기록만 가져오기
  List<CareRecord> get todayRecords {
    return _records.where((record) {
      return record.timestamp.year == _currentDate.year &&
             record.timestamp.month == _currentDate.month &&
             record.timestamp.day == _currentDate.day;
    }).toList()
      ..sort((a, b) => b.timestamp.compareTo(a.timestamp)); // 최신순 정렬
  }

  /// 날짜별로 그룹화된 기록
  Map<String, List<CareRecord>> get groupedRecords {
    final Map<String, List<CareRecord>> grouped = {};
    for (var record in _records) {
      final dateKey = DateFormat('yyyy-MM-dd').format(record.timestamp);
      if (!grouped.containsKey(dateKey)) {
        grouped[dateKey] = [];
      }
      grouped[dateKey]!.add(record);
    }
    // 각 날짜의 기록을 최신순으로 정렬
    grouped.forEach((key, value) {
      value.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    });
    return grouped;
  }

  /// 모든 기록 불러오기
  Future<void> loadRecords() async {
    _records = await _storageService.loadRecords();
    notifyListeners();
  }

  /// 새 기록 추가
  Future<void> addRecord(CareType type, DateTime timestamp, String note) async {
    final newRecord = CareRecord(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      type: type,
      timestamp: timestamp,
      note: note,
    );

    _records.add(newRecord);
    await _storageService.saveRecords(_records);
    notifyListeners();
  }

  /// 기록 수정
  Future<void> updateRecord(CareRecord updatedRecord) async {
    final index = _records.indexWhere((r) => r.id == updatedRecord.id);
    if (index != -1) {
      _records[index] = updatedRecord;
      await _storageService.saveRecords(_records);
      notifyListeners();
    }
  }

  /// 기록 삭제
  Future<void> deleteRecord(String id) async {
    _records.removeWhere((record) => record.id == id);
    await _storageService.saveRecords(_records);
    notifyListeners();
  }

  /// 날짜 변경
  void changeDate(DateTime newDate) {
    _currentDate = newDate;
    notifyListeners();
  }

  /// 자정 타이머 초기화 - 자정이 되면 자동으로 다음 날로 전환
  void _initializeMidnightTimer() {
    _midnightTimer?.cancel();

    final now = DateTime.now();
    final tomorrow = DateTime(now.year, now.month, now.day + 1);
    final duration = tomorrow.difference(now);

    _midnightTimer = Timer(duration, () {
      _currentDate = DateTime.now();
      notifyListeners();
      _initializeMidnightTimer(); // 다음 자정을 위해 타이머 재설정
    });
  }

  @override
  void dispose() {
    _midnightTimer?.cancel();
    super.dispose();
  }
}
