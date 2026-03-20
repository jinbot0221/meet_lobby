import 'package:flutter/material.dart';
import 'package:meet_lobby/screens/chat_detail_page.dart';
import 'package:meet_lobby/state/app_state.dart';

class ChatsPage extends StatelessWidget {
  const ChatsPage({super.key, required this.appState});

  final AppState appState;

  @override
  Widget build(BuildContext context) {
    final chats = appState.chats;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('채팅', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 12),
        if (chats.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text('매치 후 대화를 시작하면 여기에 보여요.'),
            ),
          )
        else
          ...chats.map(
            (chat) => ListTile(
              title: Text(chat.nickname),
              subtitle: Text(chat.lastMessage),
              onTap: () {
                Navigator.of(context).pushNamed(
                  ChatDetailPage.routeName,
                  arguments: ChatDetailArgs(userId: chat.userId, nickname: chat.nickname),
                );
              },
            ),
          ),
      ],
    );
  }
}
