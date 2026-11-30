import 'dart:math';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wheel_mobile/features/tools/domain/team_picker.dart';
import 'package:wheel_mobile/features/tools/presentation/bloc/match_timer_cubit.dart';

void main() {
  group('team picker', () {
    final players = [
      for (var i = 0; i < 4; i++) PickPlayer('strong$i', level: 3),
      for (var i = 0; i < 4; i++) PickPlayer('mid$i'),
      for (var i = 0; i < 3; i++) PickPlayer('casual$i', level: 1),
    ];

    test('everyone is picked exactly once', () {
      final teams = splitTeams(players, 3, random: Random(1));

      final names = teams.expand((t) => t).map((p) => p.name).toList()..sort();
      expect(names, (players.map((p) => p.name).toList()..sort()));
    });

    test('team sizes differ by at most one', () {
      for (final n in [2, 3, 4]) {
        final sizes = splitTeams(
          players,
          n,
          random: Random(n),
        ).map((t) => t.length);
        expect(sizes.reduce(max) - sizes.reduce(min), lessThanOrEqualTo(1));
      }
    });

    test('strong players are spread across teams', () {
      for (var seed = 0; seed < 20; seed++) {
        final teams = splitTeams(players, 2, random: Random(seed));
        for (final team in teams) {
          expect(team.where((p) => p.level == 3), hasLength(2));
        }
        final strengths = teams.map(teamStrength).toList();
        expect((strengths[0] - strengths[1]).abs(), lessThanOrEqualTo(2));
      }
    });

    test('tapping a player cycles the level 1 → 2 → 3 → 1', () {
      const p = PickPlayer('x', level: 1);

      expect(p.nextLevel().level, 2);
      expect(p.nextLevel().nextLevel().level, 3);
      expect(p.nextLevel().nextLevel().nextLevel().level, 1);
    });
  });

  group('match timer', () {
    var now = 0;
    MatchTimerCubit build() => MatchTimerCubit(now: () => now);

    setUp(() => now = 1000000);

    test('accumulates running time across pauses', () {
      final cubit = build()..toggle(); // start at 1,000,000
      now += 60000;
      cubit.toggle(); // pause after 60 s
      now += 30000; // paused time doesn't count
      expect(cubit.state.elapsedMs(now), 60000);
      cubit.toggle(); // resume
      now += 15000;
      expect(cubit.state.elapsedMs(now), 75000);
      expect(cubit.state.isRunning, isTrue);
    });

    test('signals the end of a half', () {
      final cubit = build()
        ..setHalf(10)
        ..toggle();
      now += 9 * 60000;
      expect(cubit.state.halfReached(now), isFalse);
      now += 60000;
      expect(cubit.state.halfReached(now), isTrue);
    });

    blocTest<MatchTimerCubit, MatchTimerState>(
      'goals never go below zero; reset keeps the half length',
      build: build,
      act: (c) => c
        ..setHalf(25)
        ..goal(home: true)
        ..goal(home: false, delta: -1)
        ..reset(),
      expect: () => [
        const MatchTimerState(halfMinutes: 25),
        const MatchTimerState(halfMinutes: 25, home: 1),
        const MatchTimerState(halfMinutes: 25),
      ],
    );
  });
}
