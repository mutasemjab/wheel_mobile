import 'package:equatable/equatable.dart';

import '../../../../core/entities/enums.dart';

/// One match from the fan's personal log ("مبارياتي").
final class FanGame extends Equatable {
  const FanGame({
    this.id,
    required this.playedOn,
    this.opponent,
    required this.teamScore,
    required this.opponentScore,
    this.goals = 0,
    this.assists = 0,
    this.notes,
  });

  /// null for a game not saved yet.
  final int? id;

  /// `YYYY-MM-DD`.
  final String playedOn;
  final String? opponent;
  final int teamScore;
  final int opponentScore;
  final int goals;
  final int assists;
  final String? notes;

  MatchResult get result => teamScore > opponentScore
      ? MatchResult.win
      : teamScore < opponentScore
      ? MatchResult.loss
      : MatchResult.draw;

  @override
  List<Object?> get props => [
    id,
    playedOn,
    opponent,
    teamScore,
    opponentScore,
    goals,
    assists,
    notes,
  ];
}

final class GameStats extends Equatable {
  const GameStats({
    this.played = 0,
    this.wins = 0,
    this.draws = 0,
    this.losses = 0,
    this.goals = 0,
    this.assists = 0,
    this.goalsPerGame = 0,
    this.winPct = 0,
  });

  final int played, wins, draws, losses, goals, assists, winPct;
  final double goalsPerGame;

  @override
  List<Object?> get props => [
    played,
    wins,
    draws,
    losses,
    goals,
    assists,
    goalsPerGame,
    winPct,
  ];
}

final class MyGames extends Equatable {
  const MyGames({this.games = const [], this.stats = const GameStats()});

  final List<FanGame> games;
  final GameStats stats;

  @override
  List<Object?> get props => [games, stats];
}
