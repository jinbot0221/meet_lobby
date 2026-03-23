class UserProfile {
  const UserProfile({
    required this.nickname,
    required this.jobGroup,
    required this.bio,
    required this.favoriteGames,
    required this.playTime,
  });

  final String nickname;
  final String jobGroup;
  final String bio;
  final List<String> favoriteGames;
  final String playTime;
}

class Candidate {
  const Candidate({
    required this.id,
    required this.nickname,
    required this.age,
    required this.jobGroup,
    required this.games,
    required this.playStyle,
    required this.playTime,
    required this.bio,
    required this.matchScore,
  });

  final String id;
  final String nickname;
  final int age;
  final String jobGroup;
  final List<String> games;
  final String playStyle;
  final String playTime;
  final String bio;
  final int matchScore;
}

class ChatPreview {
  const ChatPreview({
    required this.userId,
    required this.nickname,
    required this.lastMessage,
    required this.updatedAt,
  });

  final String userId;
  final String nickname;
  final String lastMessage;
  final DateTime updatedAt;
}

class ChatMessage {
  const ChatMessage({
    required this.fromMe,
    required this.message,
    required this.sentAt,
  });

  final bool fromMe;
  final String message;
  final DateTime sentAt;
}
