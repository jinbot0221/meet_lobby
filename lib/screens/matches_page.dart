import 'package:flutter/material.dart';
import 'package:meet_lobby/screens/chat_detail_page.dart';
import 'package:meet_lobby/state/app_state.dart';

class MatchesPage extends StatelessWidget {
  const MatchesPage({super.key, required this.appState});

  final AppState appState;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('매치된 유저', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 12),
        if (appState.matches.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text('아직 매치가 없어요. 추천 탭에서 좋아요를 눌러보세요.'),
            ),
          )
        else
          ...appState.matches.map(
            (match) => Card(
              child: ListTile(
                title: Text(match.nickname),
                subtitle: Text('공통 게임: ${match.games.join(', ')}'),
                trailing: FilledButton(
                  onPressed: () {
                    Navigator.of(context).pushNamed(
                      ChatDetailPage.routeName,
                      arguments: ChatDetailArgs(userId: match.id, nickname: match.nickname),
                    );
                  },
                  child: const Text('대화하기'),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
