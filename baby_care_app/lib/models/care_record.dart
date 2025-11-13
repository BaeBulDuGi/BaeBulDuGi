import 'care_type.dart';

/// 케어 기록 모델
class CareRecord {
  final String id;
  final CareType type;
  final DateTime timestamp;
  final String note;

  CareRecord({
    required this.id,
    required this.type,
    required this.timestamp,
    this.note = '',
  });

  /// JSON으로 변환
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type.name,
      'timestamp': timestamp.toIso8601String(),
      'note': note,
    };
  }

  /// JSON에서 객체 생성
  factory CareRecord.fromJson(Map<String, dynamic> json) {
    return CareRecord(
      id: json['id'] as String,
      type: CareType.values.firstWhere((e) => e.name == json['type']),
      timestamp: DateTime.parse(json['timestamp'] as String),
      note: json['note'] as String? ?? '',
    );
  }

  /// 복사본 생성 (일부 필드 변경)
  CareRecord copyWith({
    String? id,
    CareType? type,
    DateTime? timestamp,
    String? note,
  }) {
    return CareRecord(
      id: id ?? this.id,
      type: type ?? this.type,
      timestamp: timestamp ?? this.timestamp,
      note: note ?? this.note,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is CareRecord && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
