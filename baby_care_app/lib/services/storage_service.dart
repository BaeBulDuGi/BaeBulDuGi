import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/care_record.dart';

/// 로컬 저장소 서비스
class StorageService {
  static const String _recordsKey = 'care_records';

  /// 모든 기록 불러오기
  Future<List<CareRecord>> loadRecords() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? recordsJson = prefs.getString(_recordsKey);

      if (recordsJson == null || recordsJson.isEmpty) {
        return [];
      }

      final List<dynamic> jsonList = json.decode(recordsJson);
      return jsonList
          .map((json) => CareRecord.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      debugPrint('Failed to load records: $e');
      return [];
    }
  }

  /// 모든 기록 저장하기
  Future<bool> saveRecords(List<CareRecord> records) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonList = records.map((record) => record.toJson()).toList();
      final recordsJson = json.encode(jsonList);
      return await prefs.setString(_recordsKey, recordsJson);
    } catch (e) {
      debugPrint('Failed to save records: $e');
      return false;
    }
  }

  /// 특정 날짜의 기록 불러오기
  Future<List<CareRecord>> loadRecordsByDate(DateTime date) async {
    final allRecords = await loadRecords();
    return allRecords.where((record) {
      return record.timestamp.year == date.year &&
             record.timestamp.month == date.month &&
             record.timestamp.day == date.day;
    }).toList();
  }

  /// 모든 기록 삭제
  Future<bool> clearAllRecords() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return await prefs.remove(_recordsKey);
    } catch (e) {
      debugPrint('Failed to clear records: $e');
      return false;
    }
  }
}
