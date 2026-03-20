import 'package:flutter/material.dart';
import 'package:meet_lobby/state/app_state.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key, required this.appState});

  final AppState appState;

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late final TextEditingController bioController;

  @override
  void initState() {
    super.initState();
    bioController = TextEditingController(text: widget.appState.profile.bio);
  }

  @override
  void dispose() {
    bioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final profile = widget.appState.profile;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('내 프로필', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 12),
        ListTile(title: const Text('닉네임'), subtitle: Text(profile.nickname)),
        ListTile(title: const Text('직업군'), subtitle: Text(profile.jobGroup)),
        ListTile(title: const Text('선호 게임'), subtitle: Text(profile.favoriteGames.join(', '))),
        const SizedBox(height: 8),
        TextField(
          controller: bioController,
          maxLines: 3,
          decoration: const InputDecoration(
            labelText: '소개글',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 8),
        FilledButton(
          onPressed: () {
            widget.appState.updateBio(bioController.text);
            ScaffoldMessenger.of(context)
                .showSnackBar(const SnackBar(content: Text('소개글을 저장했어요(더미 데이터).')));
          },
          child: const Text('소개글 저장'),
        ),
      ],
    );
  }
}
