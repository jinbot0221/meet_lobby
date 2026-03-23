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