/// 케어 타입 enum
enum CareType {
  feeding('수유', '🍼'),
  diaper('기저귀', '🩲'),
  babyFood('이유식', '🥄'),
  sleep('수면', '😴'),
  medicine('약', '💊'),
  temperature('체온', '🌡️'),
  memo('메모', '📝');

  const CareType(this.koreanName, this.emoji);

  final String koreanName;
  final String emoji;
}
