import 'package:flutter/material.dart';
import 'package:meet_lobby/data/dummy_data.dart';
import 'package:meet_lobby/models/app_models.dart';
import 'package:meet_lobby/state/app_state.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.appState});

  final AppState appState;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text('안녕하세요, ${appState.profile.nickname}님',
            style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 8),
        Text('직업군: ${appState.profile.jobGroup} · 플레이 시간: ${appState.profile.playTime}'),
        const SizedBox(height: 20),
        Text('타깃 게임 필터', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: targetGames
              .map(
                (game) => FilterChip(
                  label: Text(game),
                  selected: appState.selectedGames.contains(game),
                  onSelected: (v) => appState.toggleGame(game, v),
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 20),
        Text('오늘의 추천', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        if (appState.recommendations.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text('오늘 추천을 모두 확인했어요. 내일 다시 추천이 열립니다.'),
            ),
          )
        else
          ...appState.recommendations
              .where((c) => c.games.any(appState.selectedGames.contains))
              .map((candidate) => _CandidateCard(appState: appState, candidate: candidate)),
      ],
    );
  }
}

class _CandidateCard extends StatelessWidget {
  const _CandidateCard({required this.appState, required this.candidate});

  final AppState appState;
  final Candidate candidate;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text('${candidate.nickname}, ${candidate.age}',
                    style: Theme.of(context).textTheme.titleMedium),
                const Spacer(),
                Chip(label: Text('매칭 ${candidate.matchScore}%')),
              ],
            ),
            Text('${candidate.jobGroup} · ${candidate.playStyle} · ${candidate.playTime}'),
            const SizedBox(height: 6),
            Text('게임: ${candidate.games.join(', ')}'),
            const SizedBox(height: 6),
            Text(candidate.bio),
            const SizedBox(height: 10),
            Row(
              children: [
                OutlinedButton.icon(
                  onPressed: () => appState.pass(candidate),
                  icon: const Icon(Icons.close),
                  label: const Text('패스'),
                ),
                const SizedBox(width: 8),
                FilledButton.icon(
                  onPressed: () => appState.like(candidate),
                  icon: const Icon(Icons.favorite),
                  label: const Text('좋아요'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
