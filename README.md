# meet_lobby

백엔드 없이 동작하는 **Flutter 더미데이터 기반 프론트 MVP**입니다.

## 목표
- Android/iOS 동시 개발(Flutter)
- 게임/시간대/스타일 기반 매칭 UX 빠른 검증
- 실제 API 연결 전, 화면/플로우/상태관리 선구현

## 타깃 게임
- 리그 오브 레전드 (LoL)
- 발로란트
- 오버워치
- 로스트아크
- 아이온

## 현재 구현 범위 (프론트 + 더미 데이터)
- 하단 탭 4개
  1. 추천: 게임 필터 + 추천 카드 + 좋아요/패스
  2. 매치: 좋아요한 상대 목록
  3. 채팅: 매치 상대 채팅 목록
  4. 프로필: 내 소개글 수정
- 좋아요 누르면 매치 생성 + 더미 채팅방 자동 생성
- 채팅 상세에서 메시지 전송(로컬 상태)
- 프로필 소개글 저장(로컬 상태)

## 폴더 구조
- `lib/main.dart`: 앱 시작점 + 탭 셸
- `lib/models/app_models.dart`: 도메인 모델
- `lib/data/dummy_data.dart`: 더미 데이터
- `lib/state/app_state.dart`: 전역 상태(인메모리)
- `lib/screens/*`: 화면들(추천/매치/채팅/프로필)
- `test/widget_test.dart`: 기본 위젯/플로우 테스트

## 실행
```bash
flutter pub get
flutter run
```

## 테스트
```bash
flutter test
```

## 다음 추천 작업
1. 상태관리 고도화(Provider/Riverpod/Bloc 중 선택)
2. 추천 카드 상세화(이미지, 공통점 하이라이트, 신고 버튼)
3. 온보딩/로그인/선호조건 입력 화면 추가
4. API 스펙 고정 후 `AppState`를 Repository 계층으로 분리
5. FCM/APNs 푸시 및 TestFlight/Play Internal Test 연결


## Flutter 버전 호환성
이 프로젝트는 **Flutter 3.29.x / Dart 3.7.2+** 기준으로 맞췄습니다.

만약 아래처럼 Flutter SDK 내부(`semantics.dart` 등)에서 `VoidCallback`, `SemanticsAction`, `TextDirection` 관련 에러가 대량으로 발생하면,
대부분은 **프로젝트의 Dart SDK 제약과 실제 설치된 Flutter/Dart 조합이 맞지 않을 때** 생깁니다.

### 권장 확인 순서
```bash
flutter --version
flutter doctor -v
flutter clean
flutter pub get
flutter test
```

### 현재 `pubspec.yaml` 기준
- Dart SDK: `>=3.7.2 <4.0.0`
- Flutter SDK: `>=3.29.0`

### 참고
- Flutter는 포함된 Dart SDK와 같이 써야 합니다.
- 시스템에 따로 설치된 오래된 Dart를 섞어 쓰지 않는 것이 안전합니다.
- IDE가 다른 Dart SDK 경로를 보고 있으면 Flutter SDK 내부 파일에서 타입 에러가 연쇄적으로 날 수 있습니다.

## Git에 올려서 테스트하기
아래 순서로 GitHub에 올리면 바로 테스트를 시작할 수 있습니다.

```bash
git clone <your-repo-url>
cd meet_lobby
flutter pub get
flutter test
flutter run
```

### 브랜치로 공유하는 방법
```bash
git checkout -b feat/flutter-dummy-mvp
git add .
git commit -m "Add dummy-data Flutter MVP"
git push origin feat/flutter-dummy-mvp
```

### 확인 체크리스트
- `flutter test` 통과
- Android 에뮬레이터/실기기에서 추천-매치-채팅-프로필 흐름 동작
- iOS 시뮬레이터/실기기에서 동일 플로우 동작
