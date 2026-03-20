import 'package:flutter/foundation.dart';
import 'package:meet_lobby/data/dummy_data.dart';
import 'package:meet_lobby/models/app_models.dart';

class AppState extends ChangeNotifier {
  AppState()
      : selectedGames = myDummyProfile.favoriteGames.toSet(),
        _recommendations = List<Candidate>.from(dummyCandidates),
        _profile = myDummyProfile;

  UserProfile _profile;
  List<Candidate> _recommendations;
  final List<Candidate> _matches = [];
  final Map<String, List<ChatMessage>> _chatRooms = {};

  final Set<String> selectedGames;

  UserProfile get profile => _profile;
  List<Candidate> get recommendations => List.unmodifiable(_recommendations);
  List<Candidate> get matches => List.unmodifiable(_matches);

  List<ChatPreview> get chats {
    return _chatRooms.entries
        .map((entry) {
          final candidate = _matches.firstWhere((m) => m.id == entry.key);
          final last = entry.value.last;
          return ChatPreview(
            userId: entry.key,
            nickname: candidate.nickname,
            lastMessage: last.message,
            updatedAt: last.sentAt,
          );
        })
        .toList()
      ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
  }

  List<ChatMessage> messages(String userId) =>
      List.unmodifiable(_chatRooms[userId] ?? const []);

  void toggleGame(String game, bool selected) {
    if (selected) {
      selectedGames.add(game);
    } else {
      selectedGames.remove(game);
    }
    notifyListeners();
  }

  void like(Candidate candidate) {
    _recommendations = _recommendations.where((c) => c.id != candidate.id).toList();
    if (_matches.every((m) => m.id != candidate.id)) {
      _matches.add(candidate);
      _chatRooms[candidate.id] = [
        ChatMessage(
          fromMe: false,
          message: '안녕하세요! ${candidate.games.first} 같이 하실래요?',
          sentAt: DateTime.now(),
        ),
      ];
    }
    notifyListeners();
  }

  void pass(Candidate candidate) {
    _recommendations = _recommendations.where((c) => c.id != candidate.id).toList();
    notifyListeners();
  }

  void sendMessage(String userId, String text) {
    if (text.trim().isEmpty) return;
    final room = _chatRooms[userId];
    if (room == null) return;
    room.add(
      ChatMessage(
        fromMe: true,
        message: text.trim(),
        sentAt: DateTime.now(),
      ),
    );
    notifyListeners();
  }

  void updateBio(String newBio) {
    _profile = UserProfile(
      nickname: _profile.nickname,
      jobGroup: _profile.jobGroup,
      bio: newBio,
      favoriteGames: _profile.favoriteGames,
      playTime: _profile.playTime,
    );
    notifyListeners();
  }
}
