import 'package:meet_lobby/models/app_models.dart';

const List<String> targetGames = [
  '리그 오브 레전드 (LoL)',
  '발로란트',
  '오버워치',
  '로스트아크',
  '아이온',
];

const UserProfile myDummyProfile = UserProfile(
  nickname: '소환사의하루',
  jobGroup: '디자인',
  bio: '평일 밤 랭크 한두 판, 주말엔 듀오 위주로 해요.',
  favoriteGames: ['리그 오브 레전드 (LoL)', '발로란트'],
  playTime: '평일 20:00~24:00',
);

const List<Candidate> dummyCandidates = [
  Candidate(
    id: 'u1',
    nickname: '라스트힐러',
    age: 28,
    jobGroup: '마케팅',
    games: ['오버워치', '리그 오브 레전드 (LoL)'],
    playStyle: '협동/소통형',
    playTime: '평일 21:00~01:00',
    bio: '오버워치 서포터 메인, 팀게임 좋아해요.',
    matchScore: 91,
  ),
  Candidate(
    id: 'u2',
    nickname: '발붕이',
    age: 30,
    jobGroup: '개발',
    games: ['발로란트', '아이온'],
    playStyle: '경쟁/집중형',
    playTime: '평일 22:00~02:00',
    bio: '발로란트 불멸 도전 중! 같이 티어 올려요.',
    matchScore: 87,
  ),
  Candidate(
    id: 'u3',
    nickname: '모코코원정대',
    age: 27,
    jobGroup: '교육',
    games: ['로스트아크'],
    playStyle: '캐주얼/레이드형',
    playTime: '주말 14:00~20:00',
    bio: '로아 레이드 같이 다니고 맛집 얘기해요.',
    matchScore: 82,
  ),
  Candidate(
    id: 'u4',
    nickname: '천족정찰병',
    age: 29,
    jobGroup: '의료',
    games: ['아이온', '리그 오브 레전드 (LoL)'],
    playStyle: '전략/파밍형',
    playTime: '평일 19:00~23:00',
    bio: '아이온 복귀 유저, 천족 같이 키우실 분!',
    matchScore: 79,
  ),
];
