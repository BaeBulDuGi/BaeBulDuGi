# 아기 케어 기록 앱 (Baby Care App)

Flutter를 사용하여 개발한 크로스플랫폼 육아 관리 애플리케이션입니다.

## 주요 기능

### 1. 케어 항목 기록
- 🍼 **수유**: 수유 시간 및 메모 기록
- 🩲 **기저귀**: 기저귀 교체 기록
- 🥄 **이유식**: 이유식 시간 및 내용 기록
- 😴 **수면**: 수면 패턴 기록
- 💊 **약**: 투약 기록
- 🌡️ **체온**: 체온 측정 기록
- 📝 **메모**: 일반 메모

### 2. 실시간 기록 관리
- 하루 단위로 기록 관리
- 실시간 추가, 수정, 삭제 가능
- 자동 저장 기능 (SharedPreferences 사용)

### 3. 날짜별 관리
- 날짜별로 기록 조회 가능
- 이전/다음 날짜 이동
- 캘린더를 통한 특정 날짜 선택

### 4. 자정 자동 전환
- 자정이 되면 자동으로 다음 날로 전환
- Timer를 사용한 자동 날짜 업데이트

## 기술 스택

- **Flutter**: 크로스플랫폼 UI 프레임워크
- **Dart**: 프로그래밍 언어
- **Provider**: 상태 관리
- **SharedPreferences**: 로컬 데이터 저장
- **Intl**: 날짜/시간 포맷팅 및 국제화

## 프로젝트 구조

```
lib/
├── models/                  # 데이터 모델
│   ├── care_type.dart      # 케어 타입 enum
│   └── care_record.dart    # 케어 기록 모델
├── providers/              # 상태 관리
│   └── care_provider.dart  # 케어 기록 Provider
├── services/               # 비즈니스 로직
│   └── storage_service.dart # 로컬 저장소 서비스
├── screens/                # 화면
│   └── home_screen.dart    # 메인 화면
├── widgets/                # 재사용 가능한 위젯
│   ├── care_record_card.dart        # 기록 카드
│   └── add_care_record_dialog.dart  # 기록 추가/수정 다이얼로그
└── main.dart               # 앱 진입점
```

## 시작하기

### 필요 조건

- Flutter SDK (3.38.0 이상)
- Dart SDK
- Android Studio / Xcode (플랫폼별 빌드)

### 설치 및 실행

1. 의존성 설치:
```bash
flutter pub get
```

2. 앱 실행:
```bash
flutter run
```

3. 플랫폼별 빌드:
```bash
# Android
flutter build apk

# iOS
flutter build ios

# Web
flutter build web
```

## 주요 파일 설명

### Models
- `care_type.dart`: 케어 타입 정의 (수유, 기저귀, 이유식 등)
- `care_record.dart`: 케어 기록 데이터 모델 (JSON 직렬화 포함)

### Providers
- `care_provider.dart`:
  - 기록 추가/수정/삭제 기능
  - 날짜별 기록 필터링
  - 자정 자동 날짜 전환

### Services
- `storage_service.dart`:
  - SharedPreferences를 사용한 로컬 저장
  - JSON 직렬화/역직렬화
  - 날짜별 기록 로드

### Screens & Widgets
- `home_screen.dart`: 메인 화면 (기록 목록, 날짜 선택)
- `care_record_card.dart`: 개별 기록 카드 UI
- `add_care_record_dialog.dart`: 기록 추가/수정 다이얼로그

## 기능 상세

### 자동 저장
모든 기록은 추가/수정/삭제 시 자동으로 로컬 저장소에 저장됩니다.

### 자정 자동 전환
앱이 실행 중일 때 자정이 되면 자동으로 다음 날로 전환되며, 해당 날짜의 기록이 표시됩니다.

### 날짜 탐색
- 좌우 화살표로 이전/다음 날 이동
- 캘린더 아이콘으로 특정 날짜 선택
- 오늘 날짜 표시

## 라이선스

이 프로젝트는 개인 프로젝트입니다.

## 개발자

BaeBulDuGi
