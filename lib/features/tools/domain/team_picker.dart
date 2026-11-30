import 'dart:math';

import 'package:equatable/equatable.dart';

/// A player entered in the team picker. [level] 1 (casual) … 3 (strong).
final class PickPlayer extends Equatable {
  const PickPlayer(this.name, {this.level = 2});

  static const int minLevel = 1;
  static const int maxLevel = 3;

  final String name;
  final int level;

  /// Taps cycle 1 → 2 → 3 → 1.
  PickPlayer nextLevel() =>
      PickPlayer(name, level: level >= maxLevel ? minLevel : level + 1);

  @override
  List<Object?> get props => [name, level];
}

/// Splits players into [teamCount] balanced teams: players are shuffled (so
/// equal levels land randomly), ordered strongest first, then dealt in a
/// snake draft (A B C C B A …). Team sizes differ by at most one.
List<List<PickPlayer>> splitTeams(
  List<PickPlayer> players,
  int teamCount, {
  Random? random,
}) {
  assert(teamCount >= 2, 'need at least two teams');
  final pool = [...players]..shuffle(random ?? Random());
  // Stable sort: shuffled order is kept inside the same level.
  final ordered = _stableSortByLevel(pool);
  final teams = List.generate(teamCount, (_) => <PickPlayer>[]);
  for (var i = 0; i < ordered.length; i++) {
    final round = i ~/ teamCount;
    final pos = i % teamCount;
    final team = round.isEven ? pos : teamCount - 1 - pos;
    teams[team].add(ordered[i]);
  }
  return teams;
}

int teamStrength(List<PickPlayer> team) =>
    team.fold(0, (sum, p) => sum + p.level);

List<PickPlayer> _stableSortByLevel(List<PickPlayer> pool) {
  final indexed = [for (var i = 0; i < pool.length; i++) (i, pool[i])];
  indexed.sort((a, b) {
    final byLevel = b.$2.level.compareTo(a.$2.level);
    return byLevel != 0 ? byLevel : a.$1.compareTo(b.$1);
  });
  return [for (final e in indexed) e.$2];
}
