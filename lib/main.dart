import 'package:flutter/material.dart';
import 'package:meet_lobby/screens/chat_detail_page.dart';
import 'package:meet_lobby/screens/chats_page.dart';
import 'package:meet_lobby/screens/home_page.dart';
import 'package:meet_lobby/screens/matches_page.dart';
import 'package:meet_lobby/screens/profile_page.dart';
import 'package:meet_lobby/state/app_state.dart';

void main() {
  runApp(const MeetLobbyApp());
}

class MeetLobbyApp extends StatefulWidget {
  const MeetLobbyApp({super.key});

  @override
  State<MeetLobbyApp> createState() => _MeetLobbyAppState();
}

class _MeetLobbyAppState extends State<MeetLobbyApp> {
  final AppState appState = AppState();

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: appState,
      builder: (context, _) {
        return MaterialApp(
          title: 'Meet Lobby',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            useMaterial3: true,
          ),
          home: MainShell(appState: appState),
          routes: {
            ChatDetailPage.routeName: (context) {
              final args =
                  ModalRoute.of(context)!.settings.arguments as ChatDetailArgs;
              return ChatDetailPage(appState: appState, args: args);
            },
          },
        );
      },
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key, required this.appState});

  final AppState appState;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(appState: widget.appState),
      MatchesPage(appState: widget.appState),
      ChatsPage(appState: widget.appState),
      ProfilePage(appState: widget.appState),
    ];

    return Scaffold(
      body: SafeArea(child: pages[currentIndex]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (idx) => setState(() => currentIndex = idx),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: '추천'),
          NavigationDestination(icon: Icon(Icons.favorite_border), label: '매치'),
          NavigationDestination(icon: Icon(Icons.chat_bubble_outline), label: '채팅'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: '프로필'),
        ],
      ),
    );
  }
}
